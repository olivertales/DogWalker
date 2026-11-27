import "./style.css";

app.innerHTML = `
  <h1>Dog Walker</h1>
  <p>Status da API: <strong id="apiStatus">verificando...</strong></p>
`;

const verificarApi = async () => {
  try {
    const resposta = await fetch("/api/health");
    const dados = await resposta.json();
    apiStatus.textContent = `${dados.status} (${dados.hora})`;
  } catch {
    apiStatus.textContext = "API fora do ar";
  }
};

verificarApi();
