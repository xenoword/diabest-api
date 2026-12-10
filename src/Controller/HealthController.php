<?php

namespace App\Controller;

use Nelmio\ApiDocBundle\Attribute\Model;
use OpenApi\Attributes as OA;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\JsonResponse;
use Symfony\Component\Routing\Attribute\Route;

final class HealthController extends AbstractController
{
    #[Route('/api/health', name: 'api_health', methods: ['GET'])]
    #[OA\Tag(name: 'System')]
    #[OA\Response(
        response: 200,
        description: 'API is available',
        content: new OA\JsonContent(ref: new Model(type: HealthResponse::class))
    )]
    public function __invoke(): JsonResponse
    {
        return $this->json(new HealthResponse('ok'));
    }
}

final readonly class HealthResponse
{
    public function __construct(public string $status)
    {
    }
}

