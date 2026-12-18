Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610812;
	b=c+Cfw/bLJZji87LdPuEnyDvwFtgVEl+xmJDglZfPfjppUCwSRdbKvNdTwgDupOsekaRo
	 +StIvKyEEtLtfIuUcXgXLPgoDsz1XVcVi+tdW6Dq83dLJUCGhy0ncouiQVFzzWuHtonXS
	 maiY8J9A4HPPQ23Q/CZC2wmyA5yHFNjY+kSRu4Czi0Na3UICQJvu1OV6+cvA09Hxsu8WG
	 j1So5mYkJpBErJpaY7y362pixDbUGNRpDV5oeRFYtMGNdrrDbYnpCfvhhWrerfhL3wkFt
	 tsUo2JtS36qEqVy8UF6CAUuC32L2PN0nUhWUkbH8+kEij+ZWKTmtHcbDCsqFFpTmEPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610812;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=lmKv4zLQmQyEh3CIf/JCqsyJ4N44wkpf2ZBEqgfqpGk=;
	b=bGAcaWZeJpTC/jzFjP/6Gf1YQm4Z7zqBifpirFy8tYbWlDPgvkV5gefdc6oKuSsFlAKg
	 9KpAWSuCe3M3ub9sq8rroExtViBRHsbBqcewuz5ILmEs8iDa40fnkWT2dQV0aOPoFLH1K
	 q4ud+tZLZMRl2N9yXaGYIdV5FoDtJek6G+/Ew+ghYYv1b1vQ1hOFaI44tciPanvGEpdHm
	 xbi9feohIevqG6L10ZMEIavlrL17E8/D/b/MoGsS8XF1Gz/QfpWzv96iLi36NP2qWoyFJ
	 nac53oAaRqnsBIJEFgBEJ7bm6Eqm4Ax+u9qIDCknjqzxmT53PwQ7IjR153e5+unSF9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fM4bb0Ax;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04CC606A680;
	Fri, 18 Dec 2026 16:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fM4bb0Ax
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B8B81F000DE;
	Fri, 18 Dec 2026 16:20:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797610812;
	bh=lmKv4zLQmQyEh3CIf/JCqsyJ4N44wkpf2ZBEqgfqpGk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=fM4bb0Ax1ogvPHNGOOjiZpSMPBL/2cNnnvIl/WnH6ICiXtyvDgpkiItAOXMqQP/up
	 H1ThhiB31Hze8JFoGF1ajVad8zkGRiEZno5xOvdluSn1y4W0sUuJ8c8jhqgrMi+UN1
	 X0eu0lUkdAqTCT1Hf4XMtPwCe2qnQ7WqZmtzcAv9kzb0E9xCh57iaV9ms+9okqIMyp
	 wAxIllhFrutzwWa5GvZNL6eiGPhKP0mxhiuWOx3k3sjG9HAST/JbRLZWre9MuccZzt
	 N0UvyNq5qVqHGbrRJMgGTnonYIa4XKCdcfsgM1Nqf4PlIUDV2WszrSKhU01VrwuShq
	 y/u5TXVGxQ54g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FBA9392ECDB;
	Fri, 18 Dec 2026 16:20:12 +0000 (UTC)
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
Subject: Re: [PATCH] Bluetooth: btusb: Set HCI_QUIRK_BROKEN_LL_PRIVACY for
 ATS2851
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179761081098.1314114.12876428731736295075.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 16:20:10 +0000
References: <20261216031016.26470-1-vincent@vincentlarkin.com>
In-Reply-To: <20261216031016.26470-1-vincent@vincentlarkin.com>
To: Vincent Larkin <vincent@vincentlarkin.com>
Cc: luiz.dentz@gmail.com, marcel@holtmann.org,
 linux-bluetooth@vger.kernel.org, dfrancio@gmail.com, stable@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Tue, 15 Dec 2026 21:10:14 -0600 you wrote:
> The Actions Semiconductor ATS2851 (USB 10d7:b012) sets the LL Privacy
> bit in its LE features, but address resolution doesn't work. With a
> bonded peer's IRK in the resolving list and address resolution enabled,
> the controller still reports the peer's advertisements with the raw
> resolvable private address (address type 0x01), never with the identity
> address. When the peer's IRK is in the resolving list, the host connects
> to the identity address and expects the controller to match it, so a
> bonded device that advertises from RPAs, like a phone, can't reconnect.
> 
> [...]

Here is the summary with links:
  - Bluetooth: btusb: Set HCI_QUIRK_BROKEN_LL_PRIVACY for ATS2851
    https://git.kernel.org/bluetooth/bluetooth-next/c/0c7c851510a2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


