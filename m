Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526209;
	b=qh4NnAnDU05xEjRlcnorVGJph3nwFrkMOE1rwpSXZI488RJPsl4WS/d1vPdAp3SMlAha
	 9E33dc1Gsi+O/aH1sOuLcCoYKUCdj+XVjRWv583yhDfBm2QOZFcdVU4ObwDHTIGRrgfoo
	 uwFXERjfLb8yO/yWKpGWnFfETu7KzGBth1Byex9NuLCyapO5B+cw6z6dKeLhOcJ4r7MOi
	 g03vzdR89f3L40m2DoB+roUv/zXvubecuI4XKFkqfr64vewKN37wVhSFTQOcEprHjKMnB
	 fF6yAAoz9YtWDBdXWHCfJeFoK9evN8p0QkF94NSaTUAKtVLf8zibH5BJ5zzpbUnDT4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526209;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=jafd33S3TyitgmEgNg5SPbcZGfjUFQCi0ZqgXbTCKpc=;
	b=X4O1KLysJyxhdHYgOHldc40Ou9yAwnjzE4LXFNrz9OwAFvAPb18e9hgb1YS23FNFBV3t
	 uOfVj7L1QZ0KfpD0Hlzn1KWQqGl1xTSpTsiGQRwJxb/GxBfHJKRMUy8KZWjBwsHWxxUD5
	 sI5cW3rmAZ8GFpmazTABET5BoLVoq4Wgv9nMoz3OdO5TxqT9pMAy1zQpPaFxxNcAPrwZn
	 4TUkw/r/I0B6SXFWyDYEBK5zQeSoDmAmVn1HhU0WHmeHgOEk+EEOAFy9ALP3+wtbHSUvq
	 bjFL0LblnMXiNMoqETEScSAnxMAUZPlxwFx+pOrBMsfWWXgLe2/YCLEXTqAjMv6sHHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPUrhSMD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2112F606A683
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 16:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPUrhSMD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2A001F000E7;
	Thu, 17 Dec 2026 16:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797526209;
	bh=jafd33S3TyitgmEgNg5SPbcZGfjUFQCi0ZqgXbTCKpc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=GPUrhSMDHKAKubLIQUPC3jlLS3sX7fzhfFJgpXgoeW4Va/V/jHqEPwU+3/EQfEGq0
	 LuSJ0ry7RMWz0GS4eq8y3gP+Ai+JKFsMTUYVKj6JnTwW0HOYXN8s4C5VSZaSHXcgM9
	 GyYEZAidUEf7nLZtQd2nPeoN5d5oopMLBVVulsp3Yj8s0AafajZ/RqcbhimqhwCyzd
	 mT/XGomsgTXL7WKo7IyPLIdB7IlYXNqPYhp7RwkISc6IQtyOksV3lVOmJoX047xt6X
	 eoegm4P4OB/R1We2OF9/eZW6dfzWPONBkV1gtsrfVWRJwm/PwsBDZDDS+CAQHzz2oT
	 6oPNwir89lCCA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9C1D380823D;
	Thu, 17 Dec 2026 16:50:08 +0000 (UTC)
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
Subject: Re: [PATCH v3 0/2] Bluetooth: Disable LL Privacy on Intel JfP
 (8087:0aaa)
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179752620773.553725.4799703548362066379.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 16:50:07 +0000
References: <20261216214420.339615-1-dfrancio@gmail.com>
In-Reply-To: <20261216214420.339615-1-dfrancio@gmail.com>
To: Diego Francio <dfrancio@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, marcel@holtmann.org, luiz.dentz@gmail.com

Hello:

This series was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Wed, 16 Dec 2026 18:44:18 -0300 you wrote:
> Since LL Privacy became always-on in v6.14, the Intel 9460/9462/9560
> (JfP, USB 8087:0aaa) firmware crashes with "Hardware error 0x0c" every
> few minutes when BLE HID devices are paired, dropping every connection.
> 
> Patch 1 adds HCI_QUIRK_BROKEN_LL_PRIVACY, which makes ll_privacy_capable()
> return false. Patch 2 sets it for 8087:0aaa. Other controllers are not
> affected.
> 
> [...]

Here is the summary with links:
  - [v3,1/2] Bluetooth: Add HCI_QUIRK_BROKEN_LL_PRIVACY
    https://git.kernel.org/bluetooth/bluetooth-next/c/2eccc302ddc8
  - [v3,2/2] Bluetooth: btusb: Disable LL Privacy on Intel JfP (8087:0aaa)
    https://git.kernel.org/bluetooth/bluetooth-next/c/3295cd768b6c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


