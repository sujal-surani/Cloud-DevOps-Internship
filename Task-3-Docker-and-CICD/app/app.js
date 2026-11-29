const form = document.getElementById('emp-form');
const list = document.getElementById('emp-list');

let employees = JSON.parse(localStorage.getItem('employees')) || [
  { name: 'Aarav Sharma', role: 'DevOps Engineer', dept: 'Cloud Infrastructure' },
  { name: 'Priya Patel', role: 'Backend Developer', dept: 'Engineering' }
];

function render() {
  list.innerHTML = employees.map((emp, i) => `
    <tr>
      <td>${emp.name}</td>
      <td>${emp.role}</td>
      <td>${emp.dept}</td>
      <td><button class="del-btn" onclick="removeEmp(${i})">Remove</button></td>
    </tr>
  `).join('');
  localStorage.setItem('employees', JSON.stringify(employees));
}

window.removeEmp = (index) => {
  employees.splice(index, 1);
  render();
};

form.addEventListener('submit', (e) => {
  e.preventDefault();
  employees.push({
    name: document.getElementById('emp-name').value.trim(),
    role: document.getElementById('emp-role').value.trim(),
    dept: document.getElementById('emp-dept').value.trim()
  });
  form.reset();
  render();
});

render();