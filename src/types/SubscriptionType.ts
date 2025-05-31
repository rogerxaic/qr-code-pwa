export type PrimarySubscription = {
    card: string;
    device: string;
    name: string;
    type: "primary";
};

export type SecondarySubscription = {
    card: string;
    name: string;
    type: "secondary";
};

export type SubscriptionType = PrimarySubscription | SecondarySubscription;
