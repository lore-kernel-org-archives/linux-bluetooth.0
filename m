Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531609;
	b=EfrFIwwrcYyIhAiVVcJf7m2OK9Hs7WFnZs9tITlKzUqHFA7Ss0YUSvKBSYY7dJB9OYXB
	 5eamA4cJXTN51eVmoGY1MSBMgHYFrWNvAiCXwDOUH/cziXUYVRliWSVnxtoWIXGOw0rmp
	 m0DsTeyWwbDq+O/t5ndC8R7oZw/Ifvt8z25ZCvXkhCgyzNKAY+3biWVLFfhmR8N9n1p6Z
	 1xBejJtmZlbeHpTso/fpZONLPkDCfQc3+aY2MJpl3KJLfMl+daUtsnkf9UxmWMW6mXmN9
	 brcJ0/ACARoqNNfoC4WK1IBxv27zJ1xcIisk5IB0Gqhdd60A/QbHXAXIVeUH4p9kJbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531609;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=WgZN11tN+3Z6hV5h3yb87jf6+rm2UTH7IuOvG703ONA=;
	b=tfJW1EDCEaTKDMKctBNDIvlF0RbNsXxLKo6gNLGAv2HNECRLRa6DO6EbMX2uW+O9tCE3
	 J/OozsPVx/whxd5DUEf8pwaiXwJ9RF8LWv312q1bTRoJ3WZDo3APCRnqO291p8UrETArm
	 a5MBRlcznkDszWcNXt9/Ks/IBfm8fjUOoofVKIEsA5+ZfrQbbA7MykztNViY1C0Cdql+s
	 dhEjbDivpsmi/XONkn36URjIBB8hB88xkOnyXoObrx9XNM/DqIL7w+rXyeHmn1VJxtl3A
	 ZNXcuR20cNdlxNzvxmSg72hrRUrnfLd+T4z3BsZEbcJyysTd/aAqkBxiP/ON8UoqKXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtCwEBFD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE269606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 18:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtCwEBFD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A5CA1F000D9;
	Thu, 17 Dec 2026 18:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531609;
	bh=WgZN11tN+3Z6hV5h3yb87jf6+rm2UTH7IuOvG703ONA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=QtCwEBFDVudcCHtTmSnyTfXJ5UQO+7udoikv6wEqEfSrILwIeG+F7xW7Wm0HscZcO
	 Mh2P0bXtLEMlLapotAwBZoqmE+b32RrTQf531GKlyd6VVZ0HCw14Qo+5nMVkfYPjDk
	 fKWlExxUgmCuMo5PV+2CMxf7ktVxNybaxZWcQVexigXhdT8B5vK+Vkhznzko+vwwFx
	 Gew00dp365v0M6Kdg47Z1AeZ61dFfKynCpz0JD396vDgudI1ACHglGFuOYM4wsMnyu
	 CGd55jDoWOZyfb2T+lloEtf9IhAZ5pU7GXMrtpafg0VHeuz45vECJigbdZibQAgsvG
	 ByShCPDzgxLqQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB6B380823D;
	Thu, 17 Dec 2026 18:20:09 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ v2 00/15] test: functional: Extend discovery,
 HoG and LE Audio coverage
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179753160824.613645.2157270892935620240.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 18:20:08 +0000
References: <20261216155413.91596-1-luiz.dentz@gmail.com>
In-Reply-To: <20261216155413.91596-1-luiz.dentz@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Wed, 16 Dec 2026 10:53:58 -0500 you wrote:
> From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
> 
> This adds 17 functional test cases, including parameter variants.
> 
> Observe a timed BR/EDR scan from a second bluetoothctl client and check
> that discovery ends when the scanning client exits. Exercise HoG mouse
> reports during inquiry, during SBC playback and after a daemon restart.
> 
> [...]

Here is the summary with links:
  - [BlueZ,v2,01/15] doc/functional-gap: Document timed discovery
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=05b3724ac30e
  - [BlueZ,v2,02/15] doc/functional-hog: Document mouse reports during inquiry
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=674fc07b87c0
  - [BlueZ,v2,03/15] doc/functional-a2dp: Document HoG mouse variants
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=48dddf5b4d69
  - [BlueZ,v2,04/15] doc/functional-bap: Document voice presets and set tests
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=2345118ff0fc
  - [BlueZ,v2,05/15] test: functional: Ignore stale SMONO transport removals
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=88a9025cb399
  - [BlueZ,v2,06/15] test: functional: Acquire each unicast CIS only once
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=c14dbf98d7eb
  - [BlueZ,v2,07/15] test: functional: add timed BR/EDR discovery test
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=e877eb02b3ac
  - [BlueZ,v2,08/15] test: functional: add HoG mouse test during BR/EDR inquiry
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=466c05acf0dd
  - [BlueZ,v2,09/15] test: functional: add mouse variants to A2DP and HoG tests
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=c3cb9e0bc7b9
  - [BlueZ,v2,10/15] test: functional: add duplex and SMONO voice preset checks
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=c847a83c00de
  - [BlueZ,v2,11/15] test: functional: add disconnection of both BAP set members
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=dc33de15d4a7
  - [BlueZ,v2,12/15] test: functional: add 32 kHz duplex voice with HoG input
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=012220f583c6
  - [BlueZ,v2,13/15] test: functional: add power cycling with BAP sets
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=9d16815eaffd
  - [BlueZ,v2,14/15] test: functional: add BR/EDR inquiry with a BAP set
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=5e0a82f0c54e
  - [BlueZ,v2,15/15] doc/test-functional: List the new functional test cases
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=3998c16c55fd

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


