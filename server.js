console.log('loading server.js');
const express = require('express');
const path = require('path');
const morgan = require('morgan');
const serverless = require('serverless-http');
const bodyParser = require('body-parser');
const app = express();
const port = process.env.PORT || 8080;

// Middleware
app.use(morgan('dev'));
app.use(express.json());
app.use(express.urlencoded({ extended: true }));
// body-parser (explicit) for compatibility
app.use(bodyParser.urlencoded({ extended: true }));
app.use(bodyParser.json());
app.use(express.static(path.join(__dirname, 'public')));

// Ustawienie silnika szablonów EJS
// Ensure views path is explicit for serverless environments
app.set('views', path.join(__dirname, 'views'));
app.set('view engine', 'ejs');

// Główna trasa
app.get('/', (req, res) => {
	res.render('index', { title: 'Strona główna', message: 'Witaj świecie!' });
});

// Dodatkowe trasy HTTP
app.post('/', (req, res) => {
	res.send('Got a POST request');
});

app.put('/user', (req, res) => {
	res.send('Got a PUT request at /user');
});

app.delete('/user', (req, res) => {
	res.send('Got a DELETE request at /user');
});

// Proste podstrony (routing do widoków)
app.get('/about', (req, res) => {
	res.render('about', { title: 'O mnie' });
});

app.get('/portfolio', (req, res) => {
	res.render('portfolio', { title: 'Portfolio' });
});

app.get('/contact', (req, res) => {
	res.render('contact', { title: 'Kontakt', saved: false });
});

// Obsługa formularza kontaktowego
app.post('/contact', (req, res) => {
	const { name, message } = req.body || {};
	res.render('contact', { title: 'Kontakt', saved: true, name, message });
});

// Nowa ścieżka obsługująca formularz /submit-form (zgodnie z prośbą)
const fs = require('fs');
const fsp = fs.promises;
const messagesFile = path.join(__dirname, 'data', 'messages.json');

async function ensureMessagesFile() {
	try {
		await fsp.mkdir(path.join(__dirname, 'data'), { recursive: true });
		await fsp.access(messagesFile);
	} catch (err) {
		await fsp.writeFile(messagesFile, '[]', 'utf8');
	}
}

async function saveMessage(entry) {
	await ensureMessagesFile();
	const raw = await fsp.readFile(messagesFile, 'utf8');
	let arr = [];
	try { arr = JSON.parse(raw); } catch (e) { arr = []; }
	arr.push(entry);
	console.log('Writing message to', messagesFile, 'entry=', entry);
	await fsp.writeFile(messagesFile, JSON.stringify(arr, null, 2), 'utf8');
}

app.post('/submit-form', async (req, res) => {
	const { name, email, message } = req.body || {};
	console.log('Form submit:', { name, email, message });
	try {
		await saveMessage({ name, email, message, timestamp: new Date().toISOString() });
	} catch (e) {
		console.error('Failed to save message', e);
	}
	// Odpowiadamy widokiem potwierdzającym
	res.render('contact', { title: 'Kontakt', saved: true, name, message, email });
});

// 404 handler — renderuje stronę 404
app.use((req, res, next) => {
	res.status(404).render('404', { title: 'Nie znaleziono' });
});

// Globalny handler błędów
app.use((err, req, res, next) => {
	console.error(err.stack);
	res.status(500).render('error', { title: 'Błąd serwera', error: err });
});
// Start serwera tylko gdy uruchamiany bezpośrednio (node server.js)
if (require.main === module) {
    app.listen(port, () => {
        console.log(`Aplikacja nasłuchuje na porcie ${port}`);
    });
}

// Export handler for serverless platforms
module.exports.handler = serverless(app);
// Also export the raw express app for platforms like Vercel
module.exports.app = app;
