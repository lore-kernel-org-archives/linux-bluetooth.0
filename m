Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068823;
	b=rurT9z8dQdyMrT6aPJxTeVakLG31Z8VCd/DGElscPJoT5t8bdSfjhpxAU0mZioc9YT4F
	 IOnIL1WSOaANdAFIA+xG4pE5MnfD2rAk/Yq53zulwTfj1XX0HFioz+ghvQHMk/Da1N6su
	 Ty8FQ/yDeJvXtrGgnfNTUfNhsbAGtEbN6w2fxMAbOE3FOiIdKq4z7/OgtuqKvFM1XlASo
	 KNP+Yc6Rpjn5jBMSey+oo4cE8DVPO/kyQ9lRPUDqAT5bwSwzOfaOh4C+nOE/B2rckYbxz
	 XhuniGBAkFOj/r44L3tH6Q5vr6P0LRIhwDY8aK39qE5Vgq0D9XjhD20PI8xrG5eUdwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068823;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=5ofckDITaITvjoXK2k9unkhMBOEy6pO1fPZKlzZxIjg=;
	b=hNCeVpDgqv/R06vwlJwIS9tyUEKQeKedGyrVJ8Ap68LQVsUZU8q73rSZpAE+f6CkvM3x
	 oOcaGVWYnbUN34rwQ1GNgrO2645hi3y9pPl0mh7a2S7XEM5wrV76YiDfyFOK7OTDzUX25
	 uPy1h2YaYs0h1Dcb2C5Lf5EHywyb9/vWFTiLXIe1epJN8JHwhvUdlmxkv5nYFIVvcjml4
	 BMsSmcoXDWLwutxZEUzfwtRC7VXKf+ZLLYTH1wO92Py1pHk6LcBhigztplPoJlL/e6hzr
	 GOtmiHtb8T6k0ODxvhzZq/Zxu1wrY3wKhPQzFIisSSKe3INsz5KU3cSjDgEQchuMepA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ohdPKzxd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4CA6606A68B
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 20:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ohdPKzxd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79FBC1F00896;
	Mon, 30 Nov 2026 20:00:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796068822;
	bh=5ofckDITaITvjoXK2k9unkhMBOEy6pO1fPZKlzZxIjg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ohdPKzxd+Q8nLDegx7lqscbtaasKsIuSt6QXYWri8/x4Jm3noJ0VV20acckOKAU1E
	 0LxzfpDLDMXnvV5Nrdvkx89GsKyFdc6rctIbYfK4npgvwl5t0RHVVktdtKvnITJVvP
	 /xCv883j/OB/LzRiZ79aJB7zfoMtihFzYoOl5a48ej60tqsLaEdftNjkdX4bKrOQMS
	 7CZt3uwy7UE43qINZg1pyNsQE5eyPq/kbEhJIKAdr54rZ+3dGJFTjemV95qTKtca5t
	 Ji/TGTaT1gZGjTdz0hLvK7jLz6PXvt29NuH2EDGw4d4boF5NjsZM7dl6su/w/JUWH1
	 +Co9uhoDSamgA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 7181239E8A71;
	Mon, 30 Nov 2026 20:00:22 +0000 (UTC)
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
Subject: Re: [PATCH bluetooth] Bluetooth: hci_event: Requeue failed name
 resolutions
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179606882099.3991376.4250760495505839764.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 20:00:20 +0000
References: <20261127-bt-inqcache-v1-1-9610f88a2a49@certik.com>
In-Reply-To: <20261127-bt-inqcache-v1-1-9610f88a2a49@certik.com>
To: Dickson Wu <dickson.wu@certik.com>
Cc: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com,
 marcel@holtmann.org, johan.hedberg@gmail.com

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Fri, 27 Nov 2026 15:46:47 +0000 you wrote:
> From: Dickson Wu <dickson.wu@certik.com>
> 
> When a Remote Name Request fails, hci_check_pending_name() removes the
> inquiry entry from the resolve list and changes its state to
> NAME_NOT_KNOWN, but does not add it to the unknown list.
> 
> If an Extended Inquiry Result later supplies a complete name for the
> same address, hci_inquiry_cache_update() treats the NAME_NOT_KNOWN
> entry as linked and deletes it again. This corrupts the list in
> hci_rx_work.
> 
> [...]

Here is the summary with links:
  - Bluetooth: hci_event: Requeue failed name resolutions
    https://git.kernel.org/bluetooth/bluetooth-next/c/344f98be337b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


