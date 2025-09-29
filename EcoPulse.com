<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Log Eco-Actions</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>
<header>
    <h1>Log Your Eco-Actions</h1>
    <button onclick="location.href='home.html'">Home</button>
</header>

<section id="log-actions">
    <h2>Select Category</h2>
    <select id="actionCategory">
        <option value="transport">Transport</option>
        <option value="energy">Energy</option>
        <option value="water">Water</option>
        <option value="waste">Waste</option>
        <option value="consumption">Consumption</option>
    </select>

    <h2>Enter Details</h2>
    <textarea id="actionDetails" placeholder="Describe your action here..."></textarea>

    <button onclick="submitAction()">Submit Action</button>
</section>

<section id="userPoints">
    <h2>Your Points: <span id="points">0</span></h2>
</section>

<script>
let points = 0;
function submitAction(){
    let category = document.getElementById('actionCategory').value;
    let details = document.getElementById('actionDetails').value;
    if(details.trim() === ""){
        alert("Please enter your action details!");
        return;
    }
    // Simple points calculation
    points += 10; 
    document.getElementById('points').innerText = points;
    alert(`Action logged in ${category}! Points +10`);
    document.getElementById('actionDetails').value = "";
}
</script>
</body>
</html>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Problem & Solution Hub</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>
<header>
    <h1>Problem & Solution Hub</h1>
    <button onclick="location.href='home.html'">Home</button>
</header>

<section id="report-problem">
    <h2>Report a Problem</h2>
    <input type="text" id="problemTitle" placeholder="Problem title">
    <textarea id="problemDesc" placeholder="Describe the problem"></textarea>
    <input type="file" id="problemPhoto">
    <select id="problemCategory">
        <option value="plastic">Plastic</option>
        <option value="air">Air Pollution</option>
        <option value="water">Water</option>
        <option value="deforestation">Deforestation</option>
    </select>
    <button onclick="submitProblem()">Submit Problem</button>
</section>

<section id="problemsList">
    <h2>Existing Problems</h2>
    <ul id="problems"></ul>
</section>

<script>
let problems = [];

function submitProblem(){
    let title = document.getElementById('problemTitle').value;
    let desc = document.getElementById('problemDesc').value;
    let category = document.getElementById('problemCategory').value;
    if(title.trim() === "" || desc.trim() === ""){
        alert("Enter all details!");
        return;
    }
    let problem = {title, desc, category, votes:0};
    problems.push(problem);
    displayProblems();
    document.getElementById('problemTitle').value = "";
    document.getElementById('problemDesc').value = "";
}

function displayProblems(){
    let ul = document.getElementById('problems');
    ul.innerHTML = "";
    problems.forEach((p,i)=>{
        let li = document.createElement('li');
        li.innerHTML = `<b>${p.title}</b> (${p.category}) - ${p.votes} votes
        <button onclick="voteProblem(${i})">Vote</button>
        <p>${p.desc}</p>`;
        ul.appendChild(li);
    });
}

function voteProblem(index){
    problems[index].votes += 1;
    displayProblems();
}
</script>
</body>
</html>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Community Feed</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>
<header>
    <h1>Community Feed</h1>
    <button onclick="location.href='home.html'">Home</button>
</header>

<section id="newPost">
    <h2>Share an Update</h2>
    <textarea id="postContent" placeholder="What did you do today for the planet?"></textarea>
    <button onclick="addPost()">Post</button>
</section>

<section id="feed">
    <h2>Global Updates</h2>
    <ul id="postsList"></ul>
</section>

<script>
let posts = [];
function addPost(){
    let content = document.getElementById('postContent').value;
    if(content.trim() === "") return;
    posts.unshift(content);
    displayPosts();
    document.getElementById('postContent').value = "";
}

function displayPosts(){
    let ul = document.getElementById('postsList');
    ul.innerHTML = "";
    posts.forEach(post => {
        let li = document.createElement('li');
        li.textContent = post;
        ul.appendChild(li);
    });
}
</script>
</body>
</html>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Global Impact</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>
<header>
    <h1>Global Impact Dashboard</h1>
    <button onclick="location.href='home.html'">Home</button>
</header>

<section>
    <h2>Stats (Placeholder)</h2>
    <p>Trees Planted: <span id="trees">0</span></p>
    <p>CO₂ Saved: <span id="co2">0</span> kg</p>
    <p>Cleanups Completed: <span id="cleanups">0</span></p>
</section>

<script>
let trees = 1200, co2 = 5400, cleanups = 75; // Sample data
document.getElementById('trees').innerText = trees;
document.getElementById('co2').innerText = co2;
document.getElementById('cleanups').innerText = cleanups;
</script>
</body>
</html>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Learning & Challenges</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>
<header>
    <h1>Learning & Challenges</h1>
    <button onclick="location.href='home.html'">Home</button>
</header>

<section>
    <h2>Mini-Lessons</h2>
    <ul>
        <li>Reduce Plastic Use</li>
        <li>Save Energy at Home</li>
        <li>Water Conservation Tips</li>
    </ul>

    <h2>Weekly Challenge</h2>
    <p>Plant 10 trees this week!</p>
    <button onclick="completeChallenge()">Mark Completed</button>

    <p id="challengeStatus"></p>
</section>

<script>
function completeChallenge(){
    document.getElementById('challengeStatus').innerText = "🎉 Challenge Completed! Points +50";
}
</script>
</body>
</html>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Profile & Achievements</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>
<header>
    <h1>Profile & Achievements</h1>
    <button onclick="location.href='home.html'">Home</button>
</header>

<section>
    <p>Name: Jinanshi Shah</p>
    <p>Level: Eco Warrior</p>
    <p>Eco-Score: 1200</p>
    <p>Badges: Clean River Hero, Carbon Reducer</p>
    <p>Leaderboard Position: 15</p>
</section>
</body>
</html>
