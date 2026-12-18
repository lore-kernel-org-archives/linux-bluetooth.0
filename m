Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610811;
	b=CRbczv+PcccW33s8KwqA+TeB6UwyZ18SWtmdCfN/qpywl1GHwyUa9a0maK91BbBrmHiL
	 3Yfpto86aBELXpnqK+XZgz7BP17G6slHRhPOAa1zP1Y32QZlDoWq9Db9WjcA9EPmNzXwm
	 1DvWCXe20I1cW78hZXzJHRwVvHwVKQWmH7nN3ULTtvNdlSaTFRThDbVfb4WpkFGjRpERP
	 I7WmamQjNj1Tz9MmsfB16Qz7bVparT6ZFxXMyRxviCEqXG/TpkYJ47iuTqATkQmkbhS9X
	 DgTH+gxyE6a+Ebc2Ta/JV6EmdW/qUZu3bUxew19t4eedEKkt+CviYWxEnB802SCLjeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610811;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=vTltuQdEojWckwNs876dNE7usTTV7g4jfNqLttxwKbQ=;
	b=B8shb3ssuo/KOz+m3lNJdXg8dYzj1JhYhNhB3oU8axI3wMJnAT74fHjDPVqJhnrz+GN8
	 bD8q+3rMHST7BF572qNbTxndGxpSytMmSV4T/6bcf8/UBP/b3mUz3n8L+bZl8OsUGWamh
	 U2Plg2zSHK0BnXoL5caE4Va0EGrrzV2adcgLK8ISjApb3GsNMr5FUHxxf6zNHqLc130tO
	 Y4P55JmWx61sSkkBe8KQnJXC6OCOyVf12OKU8Iu63njxChyC7pxit7T/Lpycjv2N3ySYr
	 yRo5l3oPAvJzor9kH6pNo/IDJNItGxiGiPJccO98SLlHjZkuHbAGU5wKkNdFTjfCAZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KpuaF8L7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50A16606A32D;
	Fri, 18 Dec 2026 16:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KpuaF8L7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F28901F000DB;
	Fri, 18 Dec 2026 16:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797610811;
	bh=vTltuQdEojWckwNs876dNE7usTTV7g4jfNqLttxwKbQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=KpuaF8L7SMdWgODGgJuYJIxbpozljWKOTrn/Dkpc3KRb5iyyrW/VYIG+UtJyHc+XD
	 RIuIWQetjZFPSOsa6bBZFooZxrwydiWgOWyEVjL9LWeGl1pjMqg96GY2Al8IYmsEO8
	 AAysRhusc9hEtWLewN+O76J3o2eW1E5Vgl+PBs6u5+ji1u6l63H9upf1l7kpY1aIkH
	 7q3wFNBR1B22ncMbbjsvQL7o9OySJHRMpm46Rhja8DZG4J7nQzO6HqQn8/f3qQF+Gs
	 1SnPxJoV6307zAPLLnx9J3PGPpSvHeGNN1r694v6hDMYxo64zgG8yMKO8p+GTbx7Hl
	 62RnfYY3ZwGrg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9D94392ECDB;
	Fri, 18 Dec 2026 16:20:10 +0000 (UTC)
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
Subject: Re: [PATCH] Bluetooth: btusb: Don't use LE Coded PHY on Barrot
 33fa:0010
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179761080973.1314114.6702720520006608033.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 16:20:09 +0000
References: <20261217210957.1804194-1-gocoelho@gmail.com>
In-Reply-To: <20261217210957.1804194-1-gocoelho@gmail.com>
To: =?utf-8?q?Guilherme_=C2=B4Elsa=C2=B4_Coelho_=3Cgocoelho=40gmail=2Ecom=3E?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: marcel@holtmann.org, luiz.dentz@gmail.com,
 linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
 ernesto.salvetti@tambosi.tn.it, stable@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Thu, 17 Dec 2026 18:09:57 -0300 you wrote:
> The Barrot based USB dongle with ID 33fa:0010 (product string
> "USB2.0-BT", bcdDevice 88.91) reports the LE Coded PHY feature, so the
> default PHYs include it and extended scanning is set up on both LE 1M
> and LE Coded. The controller never answers that command:
> 
>   < HCI Command: LE Set Extended Scan Parameters (0x08|0x0041) plen 13
>           Own address type: Public (0x00)
>           Filter policy: Ignore not in accept list (0x01)
>           PHYs: 0x05
>           Entry 0: LE 1M
>             Type: Passive (0x00)
>             Interval: 60.000 msec (0x0060)
>             Window: 30.000 msec (0x0030)
>           Entry 1: LE Coded
>             Type: Passive (0x00)
>             Interval: 180.000 msec (0x0120)
>             Window: 90.000 msec (0x0090)
> 
> [...]

Here is the summary with links:
  - Bluetooth: btusb: Don't use LE Coded PHY on Barrot 33fa:0010
    https://git.kernel.org/bluetooth/bluetooth-next/c/e11fc52c7a72

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


