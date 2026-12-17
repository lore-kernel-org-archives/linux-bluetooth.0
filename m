Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526208;
	b=ZOCCENaVn9rReZJcMnCZoNyfH6TyYdxOE507IyOcc7GiXHQ1FvSqKEFgG/Y1eHxZRl/2
	 sP67fo60uWUr/XyWSpo9oaujbR+KI8JhHzlkZw4lrL+asnZZ8hCU1IcXZzPMDYNZlGqw1
	 xMuuv3ML/3QBr9PpBIcP4cv9pKlSCcHluOh0KEbAfVmvDFE2dlVAWtpcp7RJaJEWQuXPH
	 ev8h9mUiqjNDCdoah0wmjYmMcML1eroLHilswhes/IWohFahBUbMLGZJI8KcUMrsARiwG
	 oJg9ahEEatfE7ekZdqQ37V2jCB9TBC77tFPZpwGd9QMxThtvDZuDvluzWY0IZBR3wkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526208;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=yE+YhKCEgrYpcrTZDu9bqG8iOUj9984SJkWqjOojWwc=;
	b=EKSVn403GF6CuQook2eetBl3AKS7/pvmRmCQNiPG8f3MNfLVKDamx9Yr5v6lvFjuTaeW
	 0dAONP4qU2Oc0RrnzhFzE9F0WcV3YSN0Qv6kVscbgITCgOZA5GmsvQne9zDV5IuS04QUg
	 Q+2qQOdHM5b0XGvSSapDeueUlorPlS1NIL1+qsMGHXp0ObaMC1mbrtwOQtvM2uFzrWwPi
	 rx4avBfiVRniE2bAkrZBllmki6I/42QvVsulKepBDS5xhfi/IEMkSQWVBg2dIT09urDjt
	 pfr+wuFepE3xjcGm2Z43QWm9zJNIYCMD5D2nC2Fafja3kgIPspqGBwKoNvVmzzinvCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sp7SLDlh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5ED2606A331;
	Thu, 17 Dec 2026 16:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sp7SLDlh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C066B1F000E4;
	Thu, 17 Dec 2026 16:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797526207;
	bh=yE+YhKCEgrYpcrTZDu9bqG8iOUj9984SJkWqjOojWwc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Sp7SLDlhzMBuGSUUOOZp6byCXI85+hm0cp/1Iw5/SsAQVNRntqIMgJiByJvAsvi8w
	 BF//S6TefVJwWpSrxPxeO94Zo8zJKJ+bEjAI4RTibsL6w2xMwquKi3bkwOkLmwTfB3
	 vXb2RKOxHJ0UIgPtBPXcNAcVrRKOoNZPDGxAnS6X+R4yd+PZRS4BkNwAX1CM0jbwUb
	 xmgXha/Juxt3UknKfnhP/cQcCOCnn5c8sc18dvfgBUY/Ug/tLWqkZDkYJNlfX1RcMm
	 xU6PbMa+DMNCPJJB0Ju6TRCfPUhMc78jeDpMc1gSOwWY3o1V9Ikitc0B9u1c2UmPGm
	 VR/DMsDdwbwxw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACB85380823D;
	Thu, 17 Dec 2026 16:50:07 +0000 (UTC)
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
Subject: Re: [PATCH 0/2] Bluetooth: hci_serdev: fix RX teardown race and
 init/unwind order
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179752620628.553725.5317175531743903018.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 16:50:06 +0000
References: <20261217142629.2183686-1-shunsheng1218@gmail.com>
In-Reply-To: <20261217142629.2183686-1-shunsheng1218@gmail.com>
To: Yaohan Li <shunsheng1218@gmail.com>
Cc: marcel@holtmann.org, luiz.dentz@gmail.com, robh@kernel.org,
 sre@kernel.org, linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This series was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Thu, 17 Dec 2026 22:26:27 +0800 you wrote:
> Hi Marcel, Luiz,
> 
> While checking hci_serdev teardown against hci_ldisc, I ran into two
> remaining lifecycle issues:
> 
> Patch 1/2 takes hu->proto_lock for read in hci_uart_receive_buf() so RX
> callbacks don't race with protocol close and hdev teardown while the
> serdev port is still open, matching hci_uart_tty_receive().
> 
> [...]

Here is the summary with links:
  - [1/2] Bluetooth: hci_serdev: serialize receive callbacks with protocol teardown
    https://git.kernel.org/bluetooth/bluetooth-next/c/54334774f6fa
  - [2/2] Bluetooth: hci_serdev: initialize HCI state before publishing protocol readiness
    https://git.kernel.org/bluetooth/bluetooth-next/c/480c38b8e2c8

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


