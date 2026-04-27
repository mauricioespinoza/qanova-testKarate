/*function fn() {
    return {
        baseUrl: 'https://jsonplaceholder.typicode.com/posts',
        baseUrl2: 'https://api.restful-api.dev/objects',
        apiKey: 'free_user_3CwT3BnR7U1r4mCfBI2EYtQAaFX'
    };
}*/

function fn() {
    var config = {};

    config.baseUrl = 'https://jsonplaceholder.typicode.com/posts';
    config.baseUrl2 = 'https://api.restful-api.dev/objects';
    config.apiKey = 'free_user_3CwT3BnR7U1r4mCfBI2EYtQAaFX';

    karate.configure('headers', {
        'x-api-key': config.apiKey,
        'Accept': 'application/json'
    });

    return config;
}

