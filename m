Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835015;
	b=BAuh+YPW4piL845mT2843WTTcMU8wtsztsXHS6XdxPXKEo6Chi0YyIFq8DrSsKEAbiqX
	 Ak4+g5JPYWcWUmKsQFz4q8x3qkSyQNUrtx3K8mvZYIYlPyX2SCgx3Z1ibaGns8i9PRYJH
	 vLXM0nGB9o3jynM2VwM0iXLUX2ewYN3o+Y8Km2R2GOSW1LZs1kAQqIv9ytV4b4SI5JoUf
	 BvZ16mMh7TXGEphGDxnq/GkNSnYpdvU2W8FEcraTJWMqfcL+lPNdugZIedFtBz19Dw6pR
	 ZxpIE6Oc5fxmQyTuKoycwmSGeYQgZLQ6zjky0LR4TUYgXOM3UOQq15UZaGF6ryhn76w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835015;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=7rrNAX45uW0R5bodeTF0jwi5Fqk7jSwmY95JwYKAC9M=;
	b=RiM//6uIOZD7VXTZQDchXhBQvxHXCpFNZUyPhTx5CvABilsLqq1oWc7Mu1CRd+1I83xx
	 YRF9dW2PvlbI+9l207InJMiFayCJDadxzOAi274yHsCiTGR2VQ894qQGK5Ptk3GsbWT28
	 zd7xcnqMYha6it5ScSrVufEROX6PzSmtjiCiLWvPDiNIiDl3n4WjmdpiR6+F+7cglkJF4
	 YfsKItATmLxikMAOrzJ9R4k50gQPBtf6TyGiPgFQKwnPDYSoDS5fRUW2GPtitrUalSpPO
	 wVggoLujSB9o0U88crI6ba9VB9fQvD4xBtrkxXpt9MI+yh44Mhz1SmKIU5k/SgFBh+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UsLakqmz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88A9E606A32D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 16:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UsLakqmz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26DB71F00A04;
	Wed,  9 Dec 2026 16:50:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835015;
	bh=7rrNAX45uW0R5bodeTF0jwi5Fqk7jSwmY95JwYKAC9M=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=UsLakqmzxOZ7AFEhnBvaZ7+dMe3zem6DVrXGIue9JiLRMyMUTo2TFn3CE+CctydKk
	 qVm2cac/Ows0LyKpXhCA7Q88JNy8LHXpGQJOd5Tc5Z8cBQHKVG+4URJag2FLvFwsPM
	 uZn5/ElwLQPe2ytq522pompkFpovoMo10rjpjrWZY+WFHWMN2cEORH3py4/at3X2oO
	 iIemVRDuCvFw3yO8uZ55+qPbnrq+beJujpwAJH6H/F7F5iVx7GypRbHtrD05XUpqrt
	 EanFXga2E2ASqyWF5UgBZ4QHSn1+3eQDCRDHQXAnXTm6zP9A0aL/GjOKwrGVQwAwXZ
	 borZmBRtsUsRA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CAC83809A33;
	Wed,  9 Dec 2026 16:50:15 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ v3 0/4] l2test: Several ECFC channels and sends on
 demand
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179683501364.2493506.5831942439657177424.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 16:50:13 +0000
References: <20261208134124.2073685-1-simon.mikuda@streamunlimited.com>
In-Reply-To: <20261208134124.2073685-1-simon.mikuda@streamunlimited.com>
To: Simon Mikuda <simon.mikuda@streamunlimited.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Tue,  8 Dec 2026 14:41:20 +0100 you wrote:
> These let l2test drive the PTS L2CAP/ECFC cases that need several
> channels in one request, or data sent after the tester reconfigured the
> channel, which a single l2test channel with a fixed frame size cannot.
> 
> Simon Mikuda (4):
>   l2test: Authorize deferred connections on the accepted socket
>   l2test: Size frames to the channel's current MTU
>   l2test: Add -j to send a burst for each line on stdin
>   l2test: Add -k to open several enhanced credit based channels
> 
> [...]

Here is the summary with links:
  - [BlueZ,v3,1/4] l2test: Authorize deferred connections on the accepted socket
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=1cbc476a4c10
  - [BlueZ,v3,2/4] l2test: Size frames to the channel's current MTU
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=8f75f4382010
  - [BlueZ,v3,3/4] l2test: Add -j to send a burst for each line on stdin
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=923f079416d7
  - [BlueZ,v3,4/4] l2test: Add -k to open several enhanced credit based channels
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=219196c81da8

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


