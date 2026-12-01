Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158209;
	b=GcF2Xcn2sD2dIPWcgBOTzB7zBYuabDIYIvIo43ykwLFtXa03qit58647+h+YS81S2Hr+
	 wFSsLs5ea1HOsDnFtwyO+s9bPbXC73IpLQwjPC6SdfhDq6/RWXZJLRT5lYNf7p1X/e+Vk
	 M55ytnqkVpTaBas06jw6KRddwY3st0EfVjpwSqk2gVOnqhmM6+kFI0SsmGUyVfSraqega
	 eEvip/8bGoy7GHjdi9x9ye7SaorEZIoJBFi8p0X/mrhem+jLZxHIsyJ3HkG50yEbbSnQb
	 yL4R24VnEGNdzTcqktI+eQa620Xa/h7F1cf+Kk1rDr1DkDj3Kk3E1DWSvUpqAFq6VZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158209;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=sbHgs+Gp+QEMGGagCSbDM7VIKDxCO/giDrJXH83LAnc=;
	b=oq0m0+zUwOSawK2azI7vTqXewOKv7vtm4Wtve9YFj4utF3lw6hLbOiZP8QAi+ero19Ln
	 kCRbCBAdjYyXDTca7ud4gGrucu6MGZZc6j2BjlRLACZge9xhdSYNnmmSx0BHaYSAiu0Tg
	 V5zFkyjyWBbI2Remi/6GcxsBfosXNmq+MUnFqFl46a8K+p15TVQ8hivJeLz660nqLkMia
	 72+SujVULz/8hzFEKJKySw6kopfpmeVgzHRysz/GRqlKa3M429wWoYYadnLe9hSQQ2geJ
	 BkfgRtWRHjo/iWkrkMPcaRSGxJexsQ/gan3akZR80mWERGPj3Zpshr0tatXMqHEc+TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYCXCC4L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6253D606A31A
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 20:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYCXCC4L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00D861F000C1;
	Tue,  1 Dec 2026 20:50:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796158209;
	bh=sbHgs+Gp+QEMGGagCSbDM7VIKDxCO/giDrJXH83LAnc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=VYCXCC4LcDccsbFfXDZE1SrVHKcjq8jQCiGUuMyV/vfBO7QUcLBAh3TJDlbczOk0L
	 zSaLl4hJulP65LqOgxucLoUxy0k6pBCLvxFYyP1e82ydefSS1a69XPC+msOWpBdSWT
	 mfYGNCPcMBnoQ3XKPYpggvqjg3lYFVwHKr+p859HESGsmbJJFjMtQWYb41Kn2CRXMP
	 b2ODLD/IcTXzbZdiCBqcZowj3mocOJXoEzpR2e3BqzFHFgEyYuQhFyJb2AeDMvlrAa
	 SMDgxgzMhrW8+MajVwZXPoRt62s5c0H4UDS07wtR0RN338b3YOKbLX/59gR2dCepJP
	 y4i70S2D1aUnA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB85F380821E;
	Tue,  1 Dec 2026 20:50:08 +0000 (UTC)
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
Subject: Re: [PATCH v3 1/2] Bluetooth: L2CAP: Fix accepting channels with
 insufficient security
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179615820749.1001355.15016576357622425984.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 20:50:07 +0000
References: <20261120154816.1745952-1-luiz.dentz@gmail.com>
In-Reply-To: <20261120154816.1745952-1-luiz.dentz@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Fri, 20 Nov 2026 10:48:15 -0500 you wrote:
> From: Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>
> 
> When the link security changes, l2cap_security_cfm() doesn't check
> that the result meets the security level required by the channels:
> 
>  - If encryption completes it sets chan->sec_level to hcon->sec_level,
>    so a channel requiring a higher security level than the one the
>    link ended up with has its requirement lowered instead of being
>    refused.
> 
> [...]

Here is the summary with links:
  - [v3,1/2] Bluetooth: L2CAP: Fix accepting channels with insufficient security
    (no matching commit)
  - [v3,2/2] Bluetooth: L2CAP: Don't offer deferred channels before security is met
    https://git.kernel.org/bluetooth/bluetooth-next/c/ef4d2b0ef0f2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


