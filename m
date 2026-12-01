Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142009;
	b=wgoT75+kMSm7QsMZx7/7OrbwIURLrZwp4FVTt5uy2c9m4yRSj38nIW3imAhbX0qNUXi3
	 6cw7hDAcsGuusXfchTFVZKj7KSrK17egiG/nZgCkhBoMKNJGHdAq4TaNxlhzLIUomALqo
	 gWvZCdqMUJR8IRgfr4cXZ1KYp6V+3eeB0yUYLuhFODvIjeGl2ciKoXqDQ5z/0uprRJ7AY
	 UmpAACQsQ4O6tMHzYmM+85GQiV1bpwChXG4lb+pnT+/2NJsuaelV7tx9GrCfx5Y8DrdpT
	 yDHrJ3cms18bbbJ7aGF7jFKkjhbmRF3cWjlrKSNut8jcYJN04i1dBjR0RDsKciDuz7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142009;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=a1CwEJf1/WuK0beBIFWxdUf4JZ1SGVamAY+bN7dzctM=;
	b=ClMtuS31IZS8p04adTETJTbTbEHk9ThLkoyHuHP0HykCNVNAmJvUqR1aDCkEDoPmdT9j
	 l+MQwBTfe/N+qZ245WoPvpqKkPfwqRXXHyPVnRCoU417nOC7n3HPxZp+LHOQNuyU9srof
	 p9fdOzbQry1Ehi9iALyJAgLgegFnWCNzZe1DLysNeGcA3/yVzm4b26TIjF5hOVvQTSkib
	 vRolMxCTF6EWDXCuLoA+FvS9XWrkibafCqrfwGAsPzaIdycEy5z0L2DS+w8Ojfm+37lTU
	 0B2oCK27y/KiQdmblaW0zVuy3vK0KE7WCKV9WrmPT07EabpkRmaWQGrQQQ2mAyVaCng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kuiqRWwT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BFA5606A33A
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 16:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kuiqRWwT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BC191F01D8D;
	Tue,  1 Dec 2026 16:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796142008;
	bh=a1CwEJf1/WuK0beBIFWxdUf4JZ1SGVamAY+bN7dzctM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=kuiqRWwTzFCwEODge5uYCGHWF6gayjHOgJ7qMDvqqV6JaZhy8peSxQ5I0m+oCC8BH
	 YCDJa0iIXIPhitQo9RFbwZTSyeEHEM9EBiyM5ESLxD+Ep0MxA8IGby9LvDBUTVGSek
	 c+nKHt2pyH0skhfPOscUm1Y+Ar2VlxsF0TYnrKKKPWMdUIXH4Q6GxXzzHLHisqg6lZ
	 5ZLS5ClV85OC77h97ydN2BRnOz83K1S0M+eDuHNthE8cLicklf8BRn6EjMVnfKAcoB
	 CLalveL3rkcwV2YG+SIxHq4PIRxTmSwJWAPk9lmdt4b7ll/UGanCUm2ZRnlwRWZavF
	 JjnF3unj48QHw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 346E3380821E;
	Tue,  1 Dec 2026 16:20:08 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ] adapter: Load defaults before probing drivers
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179614200700.849110.14148731820139318295.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 16:20:07 +0000
References: <179605857505.1239633.6683321244449767140@gmail.com>
In-Reply-To: <179605857505.1239633.6683321244449767140@gmail.com>
To: Andrea Daoud <andreadaoud6@gmail.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Mon, 30 Nov 2026 18:09:35 +0100 you wrote:
> With AutoEnable=true, the first automatic power-on can ignore the
> PageScanInterval set in main.conf. The controller starts listening for
> BR/EDR connections at its previous interval. The configured interval
> takes effect only on the next power-on. The reason is that the policy
> driver's probe can queue Set Powered before adapter registration
> queues Set Default System Configuration. Linux therefore
> programs the controller before it receives the configured interval.
> 
> [...]

Here is the summary with links:
  - [BlueZ] adapter: Load defaults before probing drivers
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=622bd0805ee8

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


