Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797285013;
	b=LwSrt5p/xAL41SOYUgqF3qEnJ3TqO2tygcemf9r9YYQ6giJG/MVKfke3y7bYyCxUkir+
	 9OuMD2ZvShR5MBkUL1IL88/ZjSQHrp7ldWdiRDYEvIS2KGPpcszL0b/wSf7CxLj3hGNIy
	 t3S0Mgq0pe/RMkt4EvmYmcZrwlb76dk7oU1VodM6turgofGjGrjODTO/ayEshxsUD27ml
	 xyPWhuG0oZ7Gd3hmHWxLjnNpBTaEohb/TPOa2RokXA2xKl00OZUI0Z/jyBoTIDscLiJHm
	 rmszeOS/Q5AWoJjZiICilbcdbxntsYR00/gvbufJC68ys8Art+l6eKCj0ptkw131sqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285013;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=HfL+9HKsjq7scaam3NSzSttGtr8Z6IRUHWVYJNsi7/4=;
	b=t6BtoCNCtUcIc01iOiKcMUANrSRyKg+UfJOfnN+1CAD0P/jrOTG47fb5J8oj2sA12mN6
	 kppe0oubnBlaJXyVL/pNvYUOx8UKnYNgO64RgrTD7yj88Xj8N5BqlS3vp/cpNyyAWTLaZ
	 45yNj/wJmyC5Asl3xiC2z1Hsg/Zh+MqoGTVKPsBahyBrT0OsDcJdR96btfkwoID9FIalN
	 JGa3ku0yTj7pIwFHeu76czA37G2kqsgVCje1C8bkrIdXtlBrcwaFgtGjnEF2MF7U0dJzS
	 t6uNKg1sniWiEV3QMXyyi3WRSJgCoose/UCLF3PwKIpX18kFnLik6KZ/T9rDjmMwRtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HhuwuWDX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B0B6606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 21:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HhuwuWDX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26AFB1F00936;
	Mon, 14 Dec 2026 21:50:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797285013;
	bh=HfL+9HKsjq7scaam3NSzSttGtr8Z6IRUHWVYJNsi7/4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=HhuwuWDXtCl5Hfx8yKXiJ5CVavjVh0ipGMy5PomUkUk8PiaP7ACzMBUc9EqU1owP/
	 GkWs+1sfkx3HHEXabt3cnRq2siWGWiZAJMpR0k4M7MNd2TaLptW1ADB95kdM2Ov14O
	 Ft7miOImN3JJMfRD4SgrBnwG/x0URde534XQFrPxzeQMsivMaOtx5L1/ex+H2FuTyz
	 LZUidGhwzxoRMZunzEFhPzNeuHFJ9vaXl4epWwNC/0laa4xlj0ym8C91Dymctfp/Nl
	 ph7zxLSP6R9PP2JIgGGSdp+lXbaOaWtk50qiAwlIv4vzLeu1SZ64DqpgFEGI6CK65H
	 x6DDtOHj6Lu3g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CACE3805D93;
	Mon, 14 Dec 2026 21:50:13 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ v5 00/39] test: functional: Add GAP, OPP,
 HoG and LE Audio tests
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179728501190.3686674.7699039163432404541.git-patchwork-notify@kernel.org>
Date: Mon, 14 Dec 2026 21:50:11 +0000
References: <20261214173255.1070867-1-luiz.dentz@gmail.com>
In-Reply-To: <20261214173255.1070867-1-luiz.dentz@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Mon, 14 Dec 2026 12:32:15 -0500 you wrote:
> From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
> 
> This adds functional test cases for GAP procedures over BR/EDR, Object
> Push, HoG devices, BAP discovery and disconnection, SMONO (audio
> configurations 8(i) and 8(ii)), broadcast audio configurations 13 and
> 14 with the 48_4_2 preset, streams running alongside discovery and HoG
> devices, and reconnection after an adapter power cycle or a bluetoothd
> restart, and lists all the test cases in doc/test-functional.rst.
> 
> [...]

Here is the summary with links:
  - [BlueZ,v5,01/39] doc/functional-gap: Document GAP test cases
    (no matching commit)
  - [BlueZ,v5,02/39] doc/functional-testing: Reference functional-gap
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=fe2d9ce21baf
  - [BlueZ,v5,03/39] doc/functional-obex: Document Object Push test cases
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=68d857f96f67
  - [BlueZ,v5,04/39] doc/functional-hog: Document mouse and discovery test cases
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=2c33e1e2e621
  - [BlueZ,v5,05/39] doc/functional-bap: Document discovery and disconnection test cases
    (no matching commit)
  - [BlueZ,v5,06/39] emulator: Report only devices with Inquiry Scan enabled
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=bffb02db031a
  - [BlueZ,v5,07/39] test: functional: add GAP tests
    (no matching commit)
  - [BlueZ,v5,08/39] gobex: Fix crash when the transport cannot take more data
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=71d4724db368
  - [BlueZ,v5,09/39] test: functional: add Object Push tests
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=ec57de9e8560
  - [BlueZ,v5,10/39] test: functional: add HoG mouse and discovery tests
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=5e8e92db3c7a
  - [BlueZ,v5,11/39] test: functional: add BAP discovery and disconnection tests
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=ef514c8e6843
  - [BlueZ,v5,12/39] shared/bap: Fix QoS direction when synchronizing to a BIG
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=eca9cf5a1001
  - [BlueZ,v5,13/39] emulator: Synchronize to PA once the receiver scans
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=b3582644d642
  - [BlueZ,v5,14/39] emulator: Report the BIGInfo of a new BIG to synchronized receivers
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=6d4d8a19fb9c
  - [BlueZ,v5,15/39] adapter: Power off the controller to switch its mode
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=b5e46d85a88f
  - [BlueZ,v5,16/39] device: Fix accepting profiles before connection is known
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=dff1c49ac197
  - [BlueZ,v5,17/39] bap: Synchronize again to a lost broadcast
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=4cfb1707d13e
  - [BlueZ,v5,18/39] doc/functional-bap: Document SMONO and broadcast AC 13/14 test cases
    (no matching commit)
  - [BlueZ,v5,19/39] test: functional: add SMONO and broadcast AC 13/14 tests
    (no matching commit)
  - [BlueZ,v5,20/39] doc/functional-bap: Document unicast with HID test case
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=036ce4173178
  - [BlueZ,v5,21/39] test: functional: add unicast with HID test
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=86476803fd34
  - [BlueZ,v5,22/39] doc/functional-a2dp: Document A2DP with inquiry and HoG test cases
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=1309c6ad8070
  - [BlueZ,v5,23/39] test: functional: add A2DP with inquiry and HoG tests
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=f9a80cdde5bb
  - [BlueZ,v5,24/39] doc/functional-hog: Document idle test case
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=c0b455b163f2
  - [BlueZ,v5,25/39] test: functional: add HoG idle test
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=93c8300f544f
  - [BlueZ,v5,26/39] doc/functional-bap: Document voice, mouse and power cycle test cases
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=ff96e03b2dbe
  - [BlueZ,v5,27/39] test: functional: add voice, mouse and power cycle unicast tests
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=a27ea7831ad5
  - [BlueZ,v5,28/39] emulator: Make receivers lose a broadcast on broadcaster reset
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=095097c24db7
  - [BlueZ,v5,29/39] doc/functional-hog: Document restart test case
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=c1a284f1ed79
  - [BlueZ,v5,30/39] test: functional: add HoG restart test
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=71aed023038b
  - [BlueZ,v5,31/39] doc/functional-a2dp: Document A2DP and HoG restart test case
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=ac3bd1e6e123
  - [BlueZ,v5,32/39] test: functional: add A2DP and HoG restart test
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=7ee426fa7418
  - [BlueZ,v5,33/39] doc/functional-bap: Document broadcast restart test case
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=df4fea6ca842
  - [BlueZ,v5,34/39] test: functional: add broadcast restart test
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=907b03d1f2ae
  - [BlueZ,v5,35/39] doc/functional-bap: Document unicast with inquiry test case
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=18fb32f2e7a2
  - [BlueZ,v5,36/39] test: functional: add unicast with inquiry test
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=9459657e2a18
  - [BlueZ,v5,37/39] doc/functional-gap: Document controller mode test case
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=58a23f4701ba
  - [BlueZ,v5,38/39] test: functional: add controller mode test
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=aabb87db5952
  - [BlueZ,v5,39/39] doc/test-functional: List the test cases
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


