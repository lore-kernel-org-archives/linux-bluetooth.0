Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068811;
	b=bFtDGaA4aaqJ+30U6m2ggATjEcnuAm6iy1G/+CugaEq91gif1ZrIlP0iBLaQs0qMV9Gj
	 APScmw5CeVuUnm401ffp4cha0CH1Vj0JfyfUW2fb111Qwff+y3VYeK4xEH0IQ80MRTS7F
	 xFrvGIZwL/JVElg93k26N8WPtF3I8DUtsBdwpo/WGsHviIkf7sTQxWkYsI2WW2XzYv2Sq
	 /bSqTJAV57/gJrbQupunesZR7jBfomFAJAcasiNa1f3fNt3rl9/C3Nr36wDy9iVuYKAVU
	 LDPI9d8F+B95N+dDALYQ2lse/KnFrX+OecuU7pOGiGSJgM78ceh7vc5jufFAJ+WXwsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068811;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=S/jkwS3IFqUjkJ7GfTLl16eoMrO5CvnWnpH5VuX2wPI=;
	b=qbiM7QSo/D52cStV6dwzGOYjF0qbw2b9I0SWwZ0Y0K2LT/VC9njpTcFf2X+ukNdimW9S
	 +eCS9fY24/IWZ0KAqqblntSPrRtQXqEpSX45VmA72EnF+WfmERXkZWRCfsNcGpzHEDRPz
	 mUIyb1uZfGAcJ42T0tkH2J4emn6pw7Zm2P1GqGy7BKdqctd6qcEunfhgnS3FDni/nQA7c
	 H1xsVl93WC0KL4V547b/VlO0bog+J3O4BwJRnGCN+786BJZrJiFngqZ352hdQTSxY+tJY
	 cVGtGvYT0I8MDp7URUjZbG8KRvXPN1gDYRLCSdPvIxnoL2aCOearKY9w7/nJjcBjMCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LILTiobu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E64EC606A330;
	Mon, 30 Nov 2026 20:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LILTiobu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D8B81F0093A;
	Mon, 30 Nov 2026 20:00:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796068810;
	bh=S/jkwS3IFqUjkJ7GfTLl16eoMrO5CvnWnpH5VuX2wPI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=LILTiobuKX23KZhfjj0t/iJNx38UYCSlOZ4zVB6pFLI4n0zLyFuRYe1HR8EMazCnv
	 bJKQdpUcRrEXlsVPPm/u6vFpzrSCq0NIQfc+2O7WILBZk4DRHMfBK/XrZ80FQOMtJk
	 3mPWlRlzntO39EcHa2jwGAjq2oceTt/n8fejdVoUE2KlOQzjsr37ksPocO45y5r1eN
	 xktlXeDZzR17BEukHUG51PouDOLwQcSMj0B6jo2P3XZrtQc4jJxkrvHtRGVCRjZ3vq
	 cA6ijCRCNFuvhFTqWXlbUcCZnUDg3zMfOcGkcBeCYtgZmaGZLrwPUIQ75lJuy4CTHJ
	 IEeMxOWj6MF3g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 7185039E8A71;
	Mon, 30 Nov 2026 20:00:10 +0000 (UTC)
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
Subject: Re: [PATCH] Bluetooth: btusb: free skb and setup packet of deferred
 TX
 URBs
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179606880899.3991376.17081504395699932788.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 20:00:08 +0000
References: <20261130064751.50405-1-ahmetbilalyazicioglu@gmail.com>
In-Reply-To: <20261130064751.50405-1-ahmetbilalyazicioglu@gmail.com>
To: =?utf-8?q?Bilal_Yaz=C4=B1c=C4=B1o=C4=9Flu_=3Cahmetbilalyazicioglu=40gmail=2E?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org,
	=?utf-8?q?com=3E?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: linux-bluetooth@vger.kernel.org, marcel@holtmann.org,
 luiz.dentz@gmail.com, linux-kernel@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Mon, 30 Nov 2026 09:47:51 +0300 you wrote:
> While the adapter is runtime suspended, submit_or_queue_tx_urb() does
> not submit TX URBs but anchors them on data->deferred, so that
> play_deferred() submits them on resume. Until then the driver owns the
> skb in urb->context and the control request in urb->setup_packet,
> which are normally freed by the completion handlers.
> 
> When these URBs are dropped instead of submitted, only the URB itself
> is freed:
> 
> [...]

Here is the summary with links:
  - Bluetooth: btusb: free skb and setup packet of deferred TX URBs
    https://git.kernel.org/bluetooth/bluetooth-next/c/0aed540213bb

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


