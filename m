Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416812;
	b=fhTjetA89kW7UUd/4huETv6OzgojioQplGqjU2tJZpnxrofiutgyhNoiHCTjMcUh6GhG
	 Om3d0U6cdgWBkf9NZczR+J3JGGdN2gowit7MHd5xzVaPFkuwigUHyFdLr2i14oM/O0Lll
	 Fvi/Rcf3fi4YEpCAfW4mCDmGirMg64jVQQejAPi2KPGBKnpL4CXT6Ti4/XnEuSBwMwPTG
	 65AP9r/xPSyBP8oa3tPFMkC5KTCnl0Gonce13TN7LkD6qmztNxhdukn2ePCEkmvW3YhXB
	 1GzpkWDVj+FbdGRUjosjye27bglMbLdaHYgkgy1Jz+h7wSTqIlJHniEsDtIikUuapTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416812;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=nn0QOnBi7aNTq46xmzXw7m/2V4TD2g4Mps4WzApNezk=;
	b=3rd99rtrJrL/jG2Aan13i07UpN65qqmZz2+C7jMQrgSrb04Oa9dsA0K7BReSvyNSq+G3
	 e2Zk0mJ2bP9/LIp/PvljDE3h33MOOymnY64aL6UhW+EyBJHPQHSs/G/TXTT3cNYo7l4wf
	 HlpTiYFllXadETrnaCjVRpf7zLhze6i1Sx1Kvr+qkQv/z4lSwWqgP4499bvXnEBQlGnTo
	 +due6BJaeKkyYh2t5V9jIznyfhGlykRPJ4PZWj2CxA+0xeA/kW4MVgoTe46sZA/BTiOWt
	 D8N7aQtmvHUAx4IE/HO/p4BJ+79xatIWHP/mXiTXnk0hV2hk43qOcEkTZcrFQ47Pdyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iAxW9sFc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F3E606A337
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 20:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iAxW9sFc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFB4E1F00A06;
	Fri,  4 Dec 2026 20:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796416811;
	bh=nn0QOnBi7aNTq46xmzXw7m/2V4TD2g4Mps4WzApNezk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=iAxW9sFcvoJ8SxLa5a8OoG9KaM8xLKfaVzUtzqsVCNbjnF7aUVSqVXBE8WFLKwiku
	 Er2oR6uoDBOgKTWaF664xKz24o3no7dAieA23EgS+UtAHSyR+pSmG3a3x6oSO1Uqxa
	 EF35K6ZABkaQWK4kercO8QELMmiqvdVAw+3wExdN49GK4WLoydyPfoeKm1FWJkwgZe
	 I8I1dqYnTpcCTEXaYzwCW4ZxRr4nvHwgI9s9zxqq+AcnBLQgGGix9LO8iA9ENmmY7B
	 oPnTHk/Tjmf/i/RPETuBuNlwXLPsupWrd9cw6eKSUxjXV9+b3RHxNPGgh7aDUW/JuJ
	 cxCTzccHQQGbQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B3F3808236;
	Fri,  4 Dec 2026 20:40:11 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH BlueZ v1] doc/ci.config: Enable CONFIG_BT_INTEL_PCIE
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179641681036.1879734.3526455316750404081.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 20:40:10 +0000
References: <20261204153550.1203932-1-luiz.dentz@gmail.com>
In-Reply-To: <20261204153550.1203932-1-luiz.dentz@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Fri,  4 Dec 2026 10:35:50 -0500 you wrote:
> From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
> 
> Enable the Intel PCIe driver so the kernel CI build tests, including
> CheckKernelLLVM with context analysis, cover drivers/bluetooth/btintel_pcie.c.
> ---
>  doc/ci.config | 2 ++
>  1 file changed, 2 insertions(+)

Here is the summary with links:
  - [BlueZ,v1] doc/ci.config: Enable CONFIG_BT_INTEL_PCIE
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=96e805a6b6bb

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


