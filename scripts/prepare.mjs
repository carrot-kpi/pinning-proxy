if (process.env.DOCKER === undefined) {
    import("husky").then(({ install }) => {
        install();
    });
}
