Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142011;
	b=SF1TsoWa5ah5PoJCHE3A4o4st3p8spKakmdvWBxrcLamTX5CB1wD/tKiQ/jVocMsYn1K
	 3lAG521Mxy/DfkvzC8yOcP37vDfLHi+MD8PgggHJjDrgnBHghqI1QcMrdk3Zk+3IElEa6
	 EI0270Jf/Fu56THlQ6pWzzOPaeevl9wvzqUyRkokLyB7hZ9i2v8V358/H5EJgiPF5HVQX
	 O98dlIebTRN2O9Z3KplI89M0gqiTE9yiWsnnginSyqzbZh3E7P9rP7i2fQiuMxuHFaTni
	 MJb0CZ90vVNxcQMWTMCVhu8ruza/99CL4GZyIFwSRFvjAc3mGR4fSqgNM7blwy6hpOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142011;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=rvL5xrGor2tm81Far28qg+K9jhdjVI6s9HfTBSmxhn8=;
	b=NLhqRMSa5gtzqPAOUF+vXjJ3VmBi00rBplnmAmXVhd6OzL1LEEqmjvOSaLWT6xjr1GWL
	 LpUpkjH6OYkyB/ro58GBpa/Jn+5PufLbWR5+OozJDp6NwY/DPLcSS0c5uKR1As1mFKgTr
	 bgUeyv2bUnfY9vvscHUhBDbX01RKIPkLlcVVIj8flsc7qn6rZSnfKHRvX8yA6+B7aCMHN
	 4FGZrbPQCDIGYX/eCTNYqPm/T/bg47mlJXRDNEOdaSjUGyymfonREintPrWxRJRx5SJ0m
	 YdGZpVluqXoy9bayn8UozCR735RPIHiRILJ+P39EWUk/VAjmqN8YBSJ1LJkBMGyrKNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eGW3fzcj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A10B60A6F5F
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 16:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eGW3fzcj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D8C41F0092C;
	Tue,  1 Dec 2026 16:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796142011;
	bh=rvL5xrGor2tm81Far28qg+K9jhdjVI6s9HfTBSmxhn8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=eGW3fzcjdWKpavdaAsB+HHNUm2ZpXm9hKEzYGd4aDdWcl2alkIJbymWaYcFBQd+Uu
	 KBZ37R8RD3ZmUIUneITHTHdp0vvzTPjwDFsWcNo71LjEWTU+1NXIBYkeoRReTpjZcr
	 fyXqRKk2BRH8zZr09syGaO1QSJrQXzeSWeagPHhAVfsDA+Gyif+ZVJ+QzmCLRLB2Ew
	 zF4QwUfvCGPdElUX4TUi1fagmCpTnspWdi44heyGUNIMpZQenkGHdJknaqyCzHjYB0
	 /wOo3PzG60cYPK816+hcPwbszX/9NyiN2QkUdS8ArXjBo/I9ObZP437qbmyMicNw4K
	 mYK7X5R/URD9g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 347B7380821E;
	Tue,  1 Dec 2026 16:20:11 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ v2 0/2] input: Do not re-page HID devices that
 disconnected on purpose
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179614200974.849110.5682211477460465672.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 16:20:09 +0000
References: <20261125041714.2691802-1-ecstaticmorse@gmail.com>
In-Reply-To: <20261125041714.2691802-1-ecstaticmorse@gmail.com>
To: Dylan MacKenzie <ecstaticmorse@gmail.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Tue, 24 Nov 2026 20:17:12 -0800 you wrote:
> The input plugin re-pages a HID device after its connection is closed
> even when the link was terminated on purpose, which takes devices that
> can be bonded to several hosts, e.g. earbuds, away from the host they
> just switched to. Details are in patch 2.
> 
> Patch 1 keeps the reason of the last disconnection in the per-bearer
> state of the device, patch 2 uses it to skip the reconnection when the
> link was terminated by the remote device or by the local host. The
> reason is checked both before the reconnection timer is started and
> every time it fires, and a timer still pending from an earlier link
> loss is cancelled when the connection is then closed on purpose. Link
> loss keeps being handled as before.
> 
> [...]

Here is the summary with links:
  - [BlueZ,v2,1/2] device: Add btd_device_get_disconnect_reason
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=35f60ce28d2d
  - [BlueZ,v2,2/2] input/device: Only auto-reconnect on link loss
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=82e9f0dac1fe

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


