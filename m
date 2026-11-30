Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068813;
	b=0kvdL6oB1IE7B+ssfkmvL+BaLU/mUifoEbxuW/cHLcSpvM3qliGwwtiVLZJE8ldQ0mwL
	 IpJZ0DJazmNl8pmXLH4bcp6tweZMLB/+venc5L1FIUxiOJorj9RpuBrR0/bbvEI09VtDH
	 tW/BFRhvyjVRETU1YUfb1nEo3E2+2LO9uz7VTGF6Z0nxo3JtYtAeVnekSsPiwn95Z8IPb
	 1K8uBipumwXDyqdJPKVKFqHXykYX91ky7YGUrfO30Ter9Jv+gaE35L7MgWXYh/K490ztP
	 jiZGjKH6QzkuzV/1WEdu5saaNxlSLLltNbcWZPhNIrSOoyq9YjhjpeCukoVVHr9DDuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068813;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=7hUmy4hRsqHvCmIcoFPZ5CQA55At2fsUVJDaCDKV7VQ=;
	b=zPOGDzQSD4h/59X6vy45c2slRfKJQGy4FPUh/6FgRFztZAI79uTsKYsvFxZp2X49LaYY
	 g5gEckkrzX5rnMMu59SL5tDYpP6utKqtWsQeeGA1yPsPWA3FL0mp0+B+a19lH+/3Mf+2r
	 gMpaoFUvb2qz2tBHM9oJCbr/ZyOJMKpl/7Vdd9cLX1bVuz3I6nGHp6KtYokRDy+XjGbOz
	 zlV6NKtPA0YVUd+U5Be7hZJUC/4XLUUvPkVBbfKj0joqV+8r7l9jQewixGLYymBKuI0Ag
	 HIuPhGcYGPU2vMitQAY+TMOFqXmn5fOsPHY8tQK4A/VntCybbYiOFL8xARWFPhU8Ldw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfC7ukfK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE1F8606A6A6;
	Mon, 30 Nov 2026 20:00:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfC7ukfK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ACEB1F00A15;
	Mon, 30 Nov 2026 20:00:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796068813;
	bh=7hUmy4hRsqHvCmIcoFPZ5CQA55At2fsUVJDaCDKV7VQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=hfC7ukfKpGfA7XGV1EgT8SBqXAyvygwy3ESQOkLk9q8kTSEw6rgAgMnakuOYNZJxC
	 V8FfgrH7EPNtKM0qygrcXDk66ZglMMD2Ly+Ajgs+Hl3CoovejI7IDxODBPR/rhpNSF
	 Rk1i6moh29r1n9Q83LcALHtiKwxmqZbUQB/wYuSFUB71Y4dVaOMWaEeYDBZlp7jZGI
	 C/QNeOXyHAX/Q7IBOc4k/3X7kQE2NN9N9V/1UfwdGTJaMWB3u5Vr9sZYQqECcd6wBP
	 qIzuwVOlhHOIOyNsEgR9lYMje02/y48JzCqwNTJntNJFM9Ieehei4QjpYXS5myMb0F
	 mAlFu9d0VGa8A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 7181839E8A71;
	Mon, 30 Nov 2026 20:00:13 +0000 (UTC)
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
Subject: Re: [PATCH v2] Bluetooth: btusb: Add QCA Rome support for Surface
 Laptop
 3 AMD (0cf3:e303)
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179606881199.3991376.8523639166368215539.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 20:00:11 +0000
References: <20261126194049.123171-1-daan@daanbouwman.nl>
In-Reply-To: <20261126194049.123171-1-daan@daanbouwman.nl>
To: Daan Bouwman <daan@daanbouwman.nl>
Cc: linux-bluetooth@vger.kernel.org, marcel@holtmann.org,
 luiz.dentz@gmail.com, linux-kernel@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Thu, 26 Nov 2026 20:40:49 +0100 you wrote:
> The Microsoft Surface Laptop 3 (AMD edition) uses a Qualcomm Atheros
> QCA6174 Bluetooth USB controller with USB ID 0cf3:e303. Without the
> BTUSB_QCA_ROME quirk, btusb binds to it as a generic controller and
> never loads the QCA rampatch and NVM firmware, leaving the controller in
> unpatched ROM mode where BLE connections fail with "unexpected event for
> opcode 0x2005" errors.
> 
> [...]

Here is the summary with links:
  - [v2] Bluetooth: btusb: Add QCA Rome support for Surface Laptop 3 AMD (0cf3:e303)
    https://git.kernel.org/bluetooth/bluetooth-next/c/592206277bd3

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


