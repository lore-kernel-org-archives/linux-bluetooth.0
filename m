Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835018;
	b=H0C8n3l63Cd/x8UAsdfoH0AXImz74kCE7uRnyWz4pNCLiKcSsSvf359rCdl37/captQC
	 nxmVz6MCDojs1M+Tk+ccX0OFCPFcuvmo2YSwRUx3KpCvF/zbLDmNjDVUXZRhCnSnjTg+a
	 SsGVg2l/8D2zOTPxSIFa8u9f+CSCbwjKrZHkbEspb42ehbXZJtZEygIkJifWcLPY3473H
	 WgPqJiXnenojD/IJ3r4qcHuyiygq5UAuozKian9LOq/YgErLfRNpmxg8cbXwRwj38WdDI
	 KDKs09zAldyj5IH+j1s7vsjIv0jMTBGI5jzRsp7iWkl7YAcpsi8tPiIwYdIMP3xIcuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835018;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Bz66pWyt9jc1cdqHarHusFBUZlBjXU2S9VuqPaHYF/4=;
	b=WrRti6hKeKIxWkUXmWOYMfYtdc/oh4s70yLh1PXIlZH0tcUkkQu+21EC/nQhuCENCl5g
	 oRf5XQWexjz9O1zXJLSVhupv5Y5US8fQ0YnBit+y4agalf+Qb0jz5pTUTbDoIThm9JFW3
	 8NEk9pIiWjM6OS32042tHsQogs06RIPSGw89yQC/Wciu7SMwiHO6Ac2q9FZEjK6H7FWU/
	 GAU1MKEk7VOc54qRUVNrNJyAh6Jsm4jLcuxlxSC2SrTD93guC0YAuNqdZjFVm+mhF/vrM
	 L9KcIm+czbJzHq0jUucm8CPAXRWxH21/rc+dsA4UNWr6wsHR8SYIGHdtE0awDVhFoMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TuCx8uny;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 857C1606A336
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 16:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TuCx8uny
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27F2D1F0092B;
	Wed,  9 Dec 2026 16:50:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835018;
	bh=Bz66pWyt9jc1cdqHarHusFBUZlBjXU2S9VuqPaHYF/4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=TuCx8uny3697mJr1C67UtQiFhm9zXx3qtAMhCnDXcHccJlRPr7YfHGzuHN5xN+KlO
	 dQPbIr7POuwDH6rg27q4P08EDpCfumrf2cBjXDJ9FisUy3j/AsA3KOChRnEyhz2jGx
	 jdSuGuhSGg/V7E4UwbJbTyY+wUt0wStM7JwDRSIviTbYZzzFS5kLEcyFm1g6vSKxSU
	 ibZoBl8UxCn8WAi3r7u//mkPV3AL2xMLCbOZUTUxCgjHsBbWFYpGbTKf7fA2y2Shnk
	 hZod61qq0bG890hTRwmeO3OShHQo7IKH6pP45dM29nTZXok8JLGX9hOGrXpPozcg9f
	 8QxJmVuxRDSEA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA493809A33;
	Wed,  9 Dec 2026 16:50:18 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ v2 1/2] adapter: Record the flags a Set Device Flags
 request sent
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179683501664.2493506.11525742885254197599.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 16:50:16 +0000
References: <20261208162603.1275131-2-weihong.guan@gmail.com>
In-Reply-To: <20261208162603.1275131-2-weihong.guan@gmail.com>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com

Hello:

This patch was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Tue,  8 Dec 2026 16:26:02 +0000 you wrote:
> Each completion of Set Device Flags recorded the device's pending flags
> as its current flags, and cleared the pending flags with them. When two
> requests are in flight, each sent with the flags pending before it, the
> second has replaced the pending flags by the time the first completes:
> the first completion then records the second's flags and clears them, and
> the second records none, although the kernel holds them.
> 
> [...]

Here is the summary with links:
  - [BlueZ,v2,1/2] adapter: Record the flags a Set Device Flags request sent
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=1884312588d5

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


