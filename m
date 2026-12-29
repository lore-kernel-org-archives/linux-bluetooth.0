Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572011;
	b=heIXhNwnn4Y0BpLIXg4ARIaZqyZQIjx+6g6qf83CRBUS4czAkMC2d9hwdxR+UQ7n46su
	 RfNTx2/X9Vz0hFAITndXoSUAnsAOfgOt2SkRXqgKa8l1KLbdh8YbZYXCHnjMGq/8ZQqny
	 ODmy6L/ayYpnWGvPrKZVDp5XyTFPq0UFjuq3QB1XOKhufKnur97tYl5cKTSspcfVEtaKZ
	 8HMTU77/OnEqosqdA9Y4t0/rF83UFN/A2/UN85oh2QPajxm3k7KR4pp9cXyKq7gcvRwuo
	 K0/QHDmev2Cz/GmxpE5WltSFKt98dQK7WR44feLZtTW5qTraO1DG665clApit44RSaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572011;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=jpjqRuWA+zYdoOs/NmZZR5a2OkTyLZGa8+QyFd7mtL4=;
	b=nun+d879fk2wC28tnWE3bnWArkLVriBilF5iN96pH9UtXcv44jYUBSfowfqi17LeaFqw
	 /2+KRzmH/5uw2fvex0V5jS8jVCibwYJhYOcMUdqH2IkkxbRVoJDqF+PTe1irit7uBQcgT
	 SKfrvvf1F89/ZinMZGOQCCjOIdRcaV57vTKabLA10RheOV2gXf2o27Jb6dxdJ3riDz6bk
	 SY+aOf90/mUgFm1Kx+VlPB4VDc+iBnoPg9V6jZsMZwnKygokFyrtv2Ur0eAD6wooXjWnb
	 a8wonMhnBLTMXuvDIVnnk6ptO0q3Ln9mblKzxl3m1Fa54PiqTteHcYhV6E8I9VF9dyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WO/l2dU/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE5C606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 19:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WO/l2dU/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A017C1F000D9;
	Tue, 29 Dec 2026 19:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798572010;
	bh=jpjqRuWA+zYdoOs/NmZZR5a2OkTyLZGa8+QyFd7mtL4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=WO/l2dU/mkPYDVJBsIeMPLzyA4RIBPPuhg/h14bDri/zjLZTvD+hO1lMimcBLguKd
	 8+ZHJPg1ZVoTuFZUKIRE/WPmM7n4WbJ6NCTOlmRmVAEf5DkKI/2X9hxSWMNMBQjcIl
	 AI/7F4QtFzHVq6FKUrzFqJBH3od+SkCSG8+wKLf6+YUGawXrkkDgp0ySqOHNb3+Ux/
	 jP/ohnqxJ8LZmRID0CEM28Zqn5zgeUpfAqRL6nsj53vdHnIPA62Ympj8SIImBrSVlL
	 owsryWrGUk6ThtODoZ+/QO9tKSxDh5XJdlVgEZwSMztzl7c3V2tBAs3TNuxWjpglp6
	 aQmpvouOzT82g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 981DF380820F;
	Tue, 29 Dec 2026 19:20:10 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ v2 0/5] Fix broadcast discovery after unicast
 playback
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179857200953.3016627.8119754631320531577.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 19:20:09 +0000
References: <20261218172502.2092634-1-luiz.dentz@gmail.com>
In-Reply-To: <20261218172502.2092634-1-luiz.dentz@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Fri, 18 Dec 2026 12:24:57 -0500 you wrote:
> From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
> 
> Switching a bonded unicast peer to broadcast can leave receivers
> without BIS transports. Probe Broadcast Audio Announcements even
> after service resolution and reuse the PA sync established during
> discovery when no other broadcast source needs it.
> 
> [...]

Here is the summary with links:
  - [BlueZ,v2,1/5] doc/functional-bap: Document switching from CIS to BIS
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=3f39c3c42aba
  - [BlueZ,v2,2/5] device: Probe broadcast announcements after service resolution
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=2bb07c51561b
  - [BlueZ,v2,3/5] bap: Ignore unicast listeners when checking for pending PA syncs
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=884c28bfcbf6
  - [BlueZ,v2,4/5] test: functional: add unicast to broadcast transitions
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=c182a1965108
  - [BlueZ,v2,5/5] doc/test-functional: List the audio sharing tests
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=96b7d17e307a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


