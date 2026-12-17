Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542406;
	b=4nwe4EZzriXzNm17F/mKY7kPc8A/TLe9HC3oES5LgpT2fSZ5OfcONwuGS4b095Hfw7GS
	 CCEY4dXloOY6w3Oh7K0fdtPFd9qFMqaxmKfzC4PQPsidgsaH+RuR6gZAIP03X0QN5X6eY
	 Pclpx0wNRP27la0wNq/aWPlzRm7CqLLTiHy2kFvGUqZtJqegktHjKDHA9DVrlEdonbFk9
	 HlibS6vs6ZRmadzTVVTV4B2d4dTqCzBUkSKOpdQ0P0qwwfGO+OKYgTUSoEfKkl3KlxDUG
	 KdMKSwnUGMCHBG6bcxEE1Gvls+7ldANPxeucSazILtUbWzYn53LHt1GSSeMkje+g8VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542406;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=vE0kzgyRFGLAKia/1uYd5p7q1DekIYhWnU/J62TeB7o=;
	b=iRFAnFmiuBObwL65x2uSr9jziB0N5BQAOWHijTiPqtVNP+o5eH2B2vYVZuMLfo4mmr7w
	 BLYSnVj2fxaWRhmF7ftOd7E2FS8KqPdnGiRyqsgysmH1gcQ0r83oQjS4qmLMAh5CAb37c
	 JUOe+9S2xNVWmTB9HrF43CFHIVeb6l2J5Bvq9jkiNmxEuC8NVfgoEIr3rpBK2wQ4aJ+dJ
	 ofzenAhxEzmFkBT77uJB8f8qg+c0XE3KBitXbpx8Yp/Zw+BW/WrHk5lqvpxDV9SoyObg3
	 eaJ8lzkm/+1lhxMQ2Dsqdqhc2IqIWuRco0e21FBQU14Tu5KiS7wSO/uupbh0zYaaSwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ns4hLuxv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F0C606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 21:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ns4hLuxv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0693B1F000D9;
	Thu, 17 Dec 2026 21:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797542406;
	bh=vE0kzgyRFGLAKia/1uYd5p7q1DekIYhWnU/J62TeB7o=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Ns4hLuxvfEd2i5ZDjZnpZ2PdOvRZuU5KtV41OdM9Ymr5cj1rpjMOekr+dQzPIzM+3
	 FCCuaoBLjeXUkvljxQdjdrnWcjjrL2m0sgnBVtRLC0if9Cq8AEBYxcr90fovDjVKGD
	 QfRt54uIWXbntrhVO+2Knx4tM3yS7YPzMjPsiOX8PcdJHz62mU3Aekl2WHDNqe6XMX
	 0olLpRyMz5rdf/17bcg/99KHU1i9G551VYTri18a6PNYNkoFsBMo8qKjbTixS7BaUW
	 NOXD8MWED5VhsLghfbf9fBiUjWfXPD8XGt5rl9s3SlWaZZQPLbSyO422twBog7LBt0
	 x/+JTXyUC9DQA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9E44380823D;
	Thu, 17 Dec 2026 21:20:05 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ] network: Fix leaking the BNEP setup socket
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179754240474.717760.2942286253204257216.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 21:20:04 +0000
References: <20261216222454.3823960-1-johannes.schneider@leica-geosystems.com>
In-Reply-To: 
 <20261216222454.3823960-1-johannes.schneider@leica-geosystems.com>
To: Johannes Schneider <johannes.schneider@leica-geosystems.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Wed, 16 Dec 2026 22:24:53 +0000 you wrote:
> bnep_setup() clears na->setup before returning FALSE, so the watch's
> destroy callback setup_destroy() finds nothing to free and the session
> leaks together with its GIOChannel and the L2CAP socket of every
> accepted PAN connection. The kernel holds its own reference to the
> socket once BNEPCONNADD succeeds, so bluetoothd does not need it.
> 
> Since Linux commit b66774b48dd9 ("Bluetooth: L2CAP: Fix UAF in channel
> timeout by holding conn ref") an open L2CAP socket keeps its l2cap_conn,
> and through it the hci_dev, alive after the controller is unregistered.
> The leaked socket then pins the controller index: a UART controller
> detached after a PAN session and attached again comes up as hci1
> instead of hci0.
> 
> [...]

Here is the summary with links:
  - [BlueZ] network: Fix leaking the BNEP setup socket
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=2a186b07c2fe

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


