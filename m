Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283806;
	b=5n7rEiG+tjeBcaXCeSqa9SUhF6eJYSQ5H2yU1zzSG0aJz+uMlHvl37feDYdJfmqSBZ36
	 ljcmiZ7tWWTyEkoFZugxsqrd2a7eecUx1crh/t3A4JOSoX33fYazExChWIgmHVjBUzNPD
	 sxQYEBX/QfbVCaBossC4M3pLOjjwDJBBozaaLwR009raYxfZ2dFWiuELvv9L2m39eQrq2
	 TXRONjg8ZHn/fJPtSO9OYcoknEdxYnDTaAgFVpiURah29alkDQBuUWCs2stn1bgWCDxSN
	 c/lRkT262pk6Hif1dF9koVGvqu29qskS5CLGcPO/XN6tUc5FWAeE0RWzzgns/akiBVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283806;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ymFEamCKE1ZR/Sp6t0jB9Dh9UEV08tx2n1GeiwlFcrA=;
	b=5VoPqjpzl2lxCDcbs4DceLFHIBdI4VcgiRhmYm1eSXFBYtqth95v9vGi8mki6hsL2cqr
	 r68KKTsjLFB9/DCHfy8rJNK5/egsm4HBU5uhkR+tJYEtrMsYsD+nA0rgkm8CtMmmZU0QP
	 nTN+ALcqpYhVcFWCZd9HnykguIvlf51ypMggbOULTkkU6YI2/vg/TqSLQto5zipIyLIKp
	 RWXsuPWZ9mnIgECbau/zbpjjtBuSNIZi786kU2NJG31huaNe5BUNwOZTlPYGXQpvZyzKA
	 h1YNvA2zMNLSsYx8lyBVzjnfTuYUETx5Xv38m1+Y8+HlMrxh47hrMrCIk/wkf3Zn8EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="biZh6f/K";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D469606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 21:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=biZh6f/K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28A721F01565;
	Mon, 14 Dec 2026 21:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797283806;
	bh=ymFEamCKE1ZR/Sp6t0jB9Dh9UEV08tx2n1GeiwlFcrA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=biZh6f/KyOfOpqxTjsjDg4u3UhXRwnWZGaJGa2AnS3sSzsdGs7sR2dIm8GG4eCyrH
	 Cc1rRbmX2bp9TZR3BOBO9srwdIgFj1QXHnFnYPYXJSwevTmxhuMIKZ1Z49gl7hCulB
	 mhALFS62pk9XilH7B0oh4WojlwMKFr2WLny+eD/DxL99aQMJPGYzWc+LNfN4dOj2u0
	 ZvgdPhQ/IJj5gZR3Jdx7S7qxRQHBBrrdvfGLQGZkqbMnougpXB00DnZWnF8BbWUTBu
	 3DlsIsYfc5n2dtfMTb59/XBHc3IZWHspOJYXRZBBrWigTbNwVE3QIo7aTw4crbjEHo
	 ITIJ+rD2K7k1w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA333805D91;
	Mon, 14 Dec 2026 21:30:06 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ v2 0/2] Auto-accept pairing of coordinated set
 members
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179728380490.3678339.14533490601325542248.git-patchwork-notify@kernel.org>
Date: Mon, 14 Dec 2026 21:30:04 +0000
References: <20261211163922.4146035-1-luiz.dentz@gmail.com>
In-Reply-To: <20261211163922.4146035-1-luiz.dentz@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Fri, 11 Dec 2026 11:39:20 -0500 you wrote:
> From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
> 
> Once a member of a coordinated set is paired the remaining members are
> connected and paired automatically. Since no Pair call is made for them,
> their Just Works confirmation currently goes to the agent, which has no
> knowledge of these devices.
> 
> [...]

Here is the summary with links:
  - [BlueZ,v2,1/2] device: Add option to auto-accept pairing of set members
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=5225ce2af068
  - [BlueZ,v2,2/2] test: functional: add BAP set pairing agent tests
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=e0290edd1c87

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


