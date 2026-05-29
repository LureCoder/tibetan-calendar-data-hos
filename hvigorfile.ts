import { harTasks } from '@ohos/hvigor-ohos-plugin';

export default {
  system: harTasks,
  plugins: [],
  configuration: {
    compileSdkVersion: '12.0.0',
    compatibleSdkVersion: '12.0.0',
    products: [
      {
        name: 'default',
        signConfig: 'default',
      }
    ]
  },
  models: [
    {
      name: 'default',
      srcPath: './src/main/ets',
      targets: [
        {
          name: 'default',
          applyToProducts: ['default']
        }
      ]
    }
  ]
}