Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612607;
	b=PMHO3M14FO1cDTZhYsw/kFH2x5CjcN6xhNKbfb1AIEFvLmSueweOumcY1MezZumlPt8v
	 xrPelZgUBGSH8oFNoXNLpdJPzUnZX2DB0GRKAZc+cJUgn7kGTcFZQwdHjTeDDYmyedtf+
	 i1foB0oOWMKZzQ60RwceukFKXCvjZwUnVeslgmGl/d+KfODl92knPeyAoOFLzJS1XsVWJ
	 EmcC1xVrWvzS4mSIOX0zKuDtxbdN/SvEQUN3zRwzhvbtqvTwh3HiGIpvCB4T0QPvA11Qj
	 VjCzaRlXd9Lg6nS4WzRj//WMlfOovvqIv+ICkFlgUvWXYn01lMaNNuzwk2c9/hJo6sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612607;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=+y6054ucN5yeiNUaX73kAAbxcfYDEQsTbAPDzYfM34E=;
	b=BOZqbhL4iFHAp/XqFOi4RcI7L9pP7UmUfe0DE1psHZece2DT01GLERTKNOvnJA4Wqwow
	 SSNilS34zk4+c5MMOBsI7f+tX/CYUKYJO9nS7otyOgik0QZMJ/ntqzdoaVhLapjlSHiG1
	 D48/jOf4cvbY1QhfIB7/utlEyzwR0vHWNOu6JH8fNvhnFWxBm6xbGJKBXAp4Heb2b/buv
	 TrlaAHfmom4ceHhVzgQlduYuzoH5BVIk6tCXjzaJ1xtaDW5FacfihE2y+gtgjdphfyLE2
	 YXLfKpIjBnraJNCJZgfWi/7BmUK7ziaBdTU/IvHZYzBmWZP/2+u/TI5vcnluOP+L2aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6pzMOPS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A12D3606A69C
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 16:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6pzMOPS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C7981F000DB;
	Fri, 18 Dec 2026 16:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612607;
	bh=+y6054ucN5yeiNUaX73kAAbxcfYDEQsTbAPDzYfM34E=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=W6pzMOPS2fay+rFWBVeexhNBXhAP/3sPfiLkoP/D8pH2taNHyBqtIrjecvFfrzxoU
	 l1AFJSTMxGzN1d5CsCFmKWhlNJ+VV05NDxoQ3CkFmYVNZko6rQJ+q7QOVeJFGUNaWw
	 fcD9URwt6MBBHEMsVcTj5HawVHo9N1w1uqGDJI6gFKC/Ui7XmsaBpTlJJE9Ld2gLkd
	 sWH4xCyA1FWff3GItaYubvgDl7NODT3Auan757xvGUWa9URSle8nOoUwlCeGD5QooQ
	 Sf56UaJee1CqjvARPBl4Ua8gknWWuZ4KUlNcwo761YBK94CDn+/s9nAZQd9dhRCaMK
	 ejd/bxX7iMYNg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32C7F392ECE5;
	Fri, 18 Dec 2026 16:50:07 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ v1 00/10] test: functional: Cover stereo LC3,
 broadcast receiver sets, AVRCP and discovery
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179761260599.1336234.5941269000068615728.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 16:50:05 +0000
References: <20261217182033.965384-1-luiz.dentz@gmail.com>
In-Reply-To: <20261217182033.965384-1-luiz.dentz@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Thu, 17 Dec 2026 13:20:23 -0500 you wrote:
> From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
> 
> This series adds eight functional cases on top of the discovery, HoG
> and LE Audio coverage series.
> 
> Exercise stereo LC3 on one CIS at 48_3_2, alone and during keyboard
> or mouse input. Allow endpoint.register to prompt for capabilities so
> both endpoints can advertise two channels in the setup scripts.
> 
> [...]

Here is the summary with links:
  - [BlueZ,v1,01/10] doc/bluetoothctl-endpoint: Document custom capabilities
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=2ab97fc1d284
  - [BlueZ,v1,02/10] doc/functional-bap: Document stereo and broadcast receiver tests
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=074668895607
  - [BlueZ,v1,03/10] doc/functional-a2dp: Document AVRCP during SBC streaming
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=b5eee8e51c69
  - [BlueZ,v1,04/10] doc/functional-gap: Document stopping a bounded scan
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=58700011439f
  - [BlueZ,v1,05/10] client/player: Allow prompting for custom capabilities
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=feba92debc43
  - [BlueZ,v1,06/10] test: functional: add single-CIS stereo with and without HoG
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=85e7309816f7
  - [BlueZ,v1,07/10] test: functional: add AVRCP playback control during SBC streaming
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=a159fca1eca1
  - [BlueZ,v1,08/10] test: functional: add early stop of bounded BR/EDR discovery
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=5b2d6fc0c0d2
  - [BlueZ,v1,09/10] test: functional: add concurrent broadcast receiver sets
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=235e1e0a1382
  - [BlueZ,v1,10/10] doc/test-functional: List the new functional test cases
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=a59f742d4265

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


