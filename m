Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797630016;
	b=CJB1ZmaSJZ/jY6uEy+uVLvdiZY8Xe/xKXUsuqUM5xvagpX1KlnQuvrt9ohuZvheFFjTE
	 ZAom5pMx9J/EVnSIS5E3uNlGy9h/P8f/AIuyRBdYVatUfrX9EFmjZUeUQFyxb2XhYmVfQ
	 pQUQ/1woKiiZBHAO1kqOjQdjHF+PJvVz+2mjfSv7Uc1YaTD2GAA6FqiRe1Fh+s5Qp2jLq
	 PwDFY/uH5vRLkkMTEqD9Fcgt2m1ynxO3p1r64NNUsN95XZbadN+dGGF4K77oXnuIr6FtH
	 FmvM6yuBPXnjjWQkBm+00sl02hZcIeDKI5BMN5/gBgbSnuEaKx/KSVA73UChXi0mDjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630016;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=iloh/UV3NyhuSpUfGV+QNkS8GCt4OW1247WIAvYv5LQ=;
	b=YuJ6JdJb4Ugm2xaA2n1yyOkYbos3USGCqAWcBkqOId8CsbKiAv6coURdh4Be9UFVCjlE
	 YKy33v8NvuhSNSCTfsMu/E+NQMe0FFInqzw22Elvtl8vrNrEOWPQW0S3JEq9UeDDFgUMq
	 56Rz1X1bZKGYmo2fAL8juosAwiHANmFYVTWInIz9hjrS3nzTkUWDzlSTQg7kwH6Qs2mmL
	 +Vm3dWn2MiECr7PkYR/odpCSIoDeXJ13dV+slSvHp71t3Fd70YandmLiOHc0ggzJBtDNX
	 a7SlHu+LLMdoQVXEeeFnEQGXt/z8SZjmVXxyS0E62IHw0O32hQwC1aYManGFu/igG9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BuMsy5tW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45CAE606A32E
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 21:40:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BuMsy5tW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F164A1F000D9;
	Fri, 18 Dec 2026 21:40:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797630016;
	bh=iloh/UV3NyhuSpUfGV+QNkS8GCt4OW1247WIAvYv5LQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=BuMsy5tWVSOVCj1Nw1V1ZdmvhU+wbdDmRhhYqyVimEgD2+an81LtGRZDOoa1bAiNa
	 lCh3l48+IqHUjxLxRdIZV+zQmMCUCXPZLWa4749pr8aSDN2mOGM3kmShpatkYsgpNf
	 vAqFtbOqB5Npfb/D14sY3KUmMxlyDT0PByZbsKLPDFf2LVz37xDxB23YM6PucmrYmh
	 mvdQjfqbZvg4SgZg4EEq9vul9i9p0C8gI7NBBB28Wztf/dYI+mH+D9QN2u24yAt8Iq
	 wn/g6vtoca6M8/tPEoh2vCBivGNKguBDHNplhNBaQK/gXKHkwrZwzA7JS+A22i4ZMw
	 xKq27b98rUXww==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9D8B392ED58;
	Fri, 18 Dec 2026 21:40:15 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ v2 1/3] shared/att: Add bt_att_chan_ref/unref
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179763001449.1970512.10852140611226167882.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 21:40:14 +0000
References: <20261218105952.1392663-1-simon.mikuda@streamunlimited.com>
In-Reply-To: <20261218105952.1392663-1-simon.mikuda@streamunlimited.com>
To: Simon Mikuda <simon.mikuda@streamunlimited.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Fri, 18 Dec 2026 11:59:50 +0100 you wrote:
> A channel is freed as soon as it is disconnected, so its users can't
> keep it until they respond to a request. Make it reference counted.
> Once disconnected the channel has no bt_att, and sending on it or
> cancelling on it fails as it does already for a channel without one.
> 
> Assisted-by: Claude:claude-opus-5-5
> 
> [...]

Here is the summary with links:
  - [BlueZ,v2,1/3] shared/att: Add bt_att_chan_ref/unref
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=1a6267bb652a
  - [BlueZ,v2,2/3] shared/gatt-server: Fix use-after-free of disconnected channel
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=f94e785b7b3d
  - [BlueZ,v2,3/3] unit/test-gatt: Add test for disconnecting with a pending read
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=8bb9b01f85ef

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


