# Working With Modules, Modularity and Reuse in CAP CDS models

Here is my project to apply concepts of Modules, Modularity and Reuse. This is a really important concept because as much more we design thinking on reuse, less work me or my colleagues will have on the future, making all our systems easy to maintain.

This exercises and concepts are being described on a DJ Adams blog post, so shout out to him. [Here is the blog serie](https://qmacro.org/blog/posts/2026/01/01/modules-modularity-and-reuse-in-cds-models/), for those who might interest.

## My annotations during the read and exercise of the blog posts

First run the followign commands to initiate the project, but this time with NPM modules and not directly from cds init

```
npm init -y
npm add @sap/cds express
npm add --save-dev @cap-js/sqlite
```

Then I started the services creation on services.cds (I created the file without the 's' on the end and it didn't work on the project root. The error of not having any resource available is really clear on the name of the folders and files CAP expects to serve)

> No models found in db/,srv/,app/,app/*,schema,services.

Created the reuse code, which is a Type named T, on the file base.cds.

I created the NPM package `@guwoody/common` and then I changed the reuse instruction from my serivices file, to point to the new NPM package. The thing is at that moment, as this was a local package, I needed to go to the NPM package.json and include the following tag to mention the base.cds is the file serving the NPM package

```
"cds": {
    "main": "base"
}
```

Despite having everything working properly by the time I change this, it's not a good practice. The framework expects a index.cds file to serve the package, so that's what I need to create (in this case I just renamed the base.cds file). This provides a public entry point to reuse packages.

To make the new package available once we deploy it's necessary to set it as a dependency with 

```
npm add @guwoody/common
```