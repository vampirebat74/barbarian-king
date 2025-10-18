class_name EnemyState extends Node


##Stores a ref to the enemy that this state belongs to
var enemy : Enemy
var state_machine : EnemyStateMachine

# What happens when we initialize this state?
func _init() -> void:
	pass

## What happens when the enemy enters this state
func enter() -> void:
	pass

##What happens when an enemy exits this state?
func exit() -> void:
	pass

## What happens during _process update in this state?
func process( _delta : float ) -> EnemyState:
	return null

## What happens during _physics_process update in this state?
func physics( _delta : float ) -> EnemyState:
	return null
