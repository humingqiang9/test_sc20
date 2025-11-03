#include "PlayerInputHandler.h"

APlayerInputHandler::APlayerInputHandler()
{
    // Set this pawn to call Tick() every frame
    PrimaryActorTick.bCanEverTick = true;
}

void APlayerInputHandler::BeginPlay()
{
    Super::BeginPlay();
}

void APlayerInputHandler::Tick(float DeltaTime)
{
    Super::Tick(DeltaTime);
}

void APlayerInputHandler::SetupInputComponent()
{
    Super::SetupInputComponent();

    if (InputComponent)
    {
        // Axis mappings
        InputComponent->BindAxis("MoveForward", this, &APlayerInputHandler::MoveForward);
        InputComponent->BindAxis("MoveRight", this, &APlayerInputHandler::MoveRight);
        InputComponent->BindAxis("LookUp", this, &APlayerInputHandler::LookUp);
        InputComponent->BindAxis("Turn", this, &APlayerInputHandler::Turn);

        // Action mappings
        InputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler::Jump);
        InputComponent->BindAction("Fire", IE_Pressed, this, &APlayerInputHandler::Fire);
    }
}

void APlayerInputHandler::MoveForward(float Value)
{
    MoveForwardValue = Value;
    // Add movement logic here
}

void APlayerInputHandler::MoveRight(float Value)
{
    MoveRightValue = Value;
    // Add movement logic here
}

void APlayerInputHandler::LookUp(float Value)
{
    AddControllerPitchInput(Value);
}

void APlayerInputHandler::Turn(float Value)
{
    AddControllerYawInput(Value);
}

void APlayerInputHandler::Jump()
{
    // Add jump logic here
}

void APlayerInputHandler::Fire()
{
    // Add fire logic here
}