Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835014;
	b=mjbtlc+jdW+OuYzNp0uV+aL1+2b0XHaeY3LGQbrcOvBeyHEl6kQo/P77Dues+H9gjn9e
	 4aYBoSvItkkrRDYqlxRRluiXpsVcZzo8weH6mp0BJpWh0THeWej/wrS251Lc1BUzrJ7tz
	 tYJ77EPfBNb50oWNVv9yX/9ol2tEsmA6hY5au1JB16uxZmX95njKUMWWKXvUdgV8kQdUe
	 MFHky3FP8aMtvQlK1OBLGvExNH+PG3UqMgDWZJuHgqZsm3uojIEKG+FYpK2v/nXFDuLrI
	 Aizy3Kgllu1LbhXUW0lTglZipeAWrnZRIoihSDTwvLZM5uVcyGkSEyyUBw1qi+WTNew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835014;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=b1nz+/wmR7KEhe7bx138M3wKwVCzqUCT/Nwf1nFgyeo=;
	b=zGEr1D4HLx9DojEpp3pb13WlE+EdUwNW/TxXfgby+Wcw4VJFcDpKBf9Eco4iAIbHxlCA
	 0jNlSrdOH8QmYWsA+E73tfZz/B7/dV7m0oNm9THZQUGp+FoYdqQehzdkwnOxON5RjnJI0
	 zn0kfSm0K0xG/LTVSO439h01vy/+7TdBiLSzvwqEU+OUBMumoUSRMK1a3xlRr56f0WmcS
	 eECR1yaWhhiIll3ttfvuZK/HiNNu51zi1nLL5kMaNVMrCG+WKOayS+l9WAgsDfrk0QIeN
	 SD4kU7a2niTuQXSwSp3MMK7kebZwb+y2ftMaShk9AF7dBZx37Oea+ZzrQLLuA/2bVgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L8dEfmOr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DA2C606A32F
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 16:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L8dEfmOr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A36481F00936;
	Wed,  9 Dec 2026 16:50:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835013;
	bh=b1nz+/wmR7KEhe7bx138M3wKwVCzqUCT/Nwf1nFgyeo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=L8dEfmOrMLbZw2/YVyLEoOH4mZcmircpUQFJ7Nmw7/rrMgelpSUFAzU/IQG+rts2B
	 lswZaZx0xi1wz5cfXVXKnZmsDlDTrzAKpkgfwoaJs/TlI1Si+w0LVKKyWAdDgR1EeK
	 Stg0fDYRdlFIksQMJnlZ5O0E8cmYoLcjJmFwfyZ00mAFqg5tA9rGVmNBSA+Zs0oLH7
	 5PKmK1BRwtKmfYpUUcQ+GDwIYIQ3hnKOV922Z1eN1cFqWg7xfbD9TUNLFmvWBpXHMG
	 6tiyEm1vicCrsNya4C+yWZ8VXNO7akSHOcBYq2LpgcGoFIasDiFFtiBdHjxNVlQawK
	 stiefmGPMpK3g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BFD3809A33;
	Wed,  9 Dec 2026 16:50:13 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ v9 0/7] monitor: Add an OBEX protocol decoder to
 btmon
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179683501215.2493506.14226066949337131544.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 16:50:12 +0000
References: <20261207162326.1412997-1-frederic.danis@collabora.com>
In-Reply-To: <20261207162326.1412997-1-frederic.danis@collabora.com>
To: =?utf-8?b?RnLDqWTDqXJpYyBEYW5pcyA8ZnJlZGVyaWMuZGFuaXNAY29sbGFib3JhLmNvbT4=?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Mon,  7 Dec 2026 17:23:19 +0100 you wrote:
> btmon currently hexdumps all OBEX traffic (RFCOMM and L2CAP GOEP), making
> PBAP/MAP/BIP/OPP sessions hard to follow in a trace. This series adds a
> dedicated OBEX dissector (monitor/obex.c) and wires it into the RFCOMM,
> L2CAP and SDP monitors.
> 
> Patch 1 strips the trailing L2CAP FCS of ERTM/Streaming mode frames,
> which was passed to the upper layer dissectors as payload.
> 
> [...]

Here is the summary with links:
  - [BlueZ,v9,1/7] monitor: Strip trailing L2CAP FCS before upper layer dissectors
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=974e2760089a
  - [BlueZ,v9,2/7] monitor: Add OBEX protocol decoder
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=69e023a6f3fb
  - [BlueZ,v9,3/7] monitor: Decode PBAP/MAP/BIP Application Parameters tags
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=af1deee9dc52
  - [BlueZ,v9,4/7] monitor: Reassemble L2CAP ERTM/Streaming SDUs
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=d68c20c4de1d
  - [BlueZ,v9,5/7] monitor: Fix RFCOMM UIH frame length and credit-only handling
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=d290ef199630
  - [BlueZ,v9,6/7] monitor: Reassemble OBEX PDUs split across RFCOMM UIH frames
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=fbf9fc873c9e
  - [BlueZ,v9,7/7] monitor: Reassemble OBEX over RFCOMM in ERTM stream order
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


