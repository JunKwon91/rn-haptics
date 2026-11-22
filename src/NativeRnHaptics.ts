import { TurboModuleRegistry, type TurboModule } from 'react-native';

export interface Spec extends TurboModule {
  trigger(pattern: string): void;
}

export default TurboModuleRegistry.getEnforcing<Spec>('RnHaptics');
