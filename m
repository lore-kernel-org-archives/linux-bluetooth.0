Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749216;
	b=QbeLjPeehccUy8tl5I6/UEsWdfDwrxnziQsDOS59jEkPoE+vPBkbhizUt/YNS+uU1aco
	 6omtxXvEUx2Ob6Q4+/yrN2R1gPrYrXtOOEs4lmtGlXMg/ONb3c+GndtgHjyNoAEiqB6So
	 Z+MH5M7olwarNORfMjfAHevvi4UfCJgdqr3V5h/D9FOHZHGhfaxipw+6FKfiZqn5nz/Uw
	 mSsxWLVTVQy3D2qQEiJ2nz9TL780kvHf9J42pKjRmB326pxP8XgvLqEUpJXcnILsBdb11
	 3W31tkFLkjQweA8cQm2RH3Qt3pTb8Q+R/RPXtQW1SQaaYMJRVIouX6FujnvxH2aN7CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749216;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=cpTLdg4fNgrywZzV+zCtJ8/9uCT71hJQm5ZXAg+gsRw=;
	b=v2xHalJQvpP4rIAubLP89lvZs/n4JVl6mZUy06s4CuO93Diy2T8bvhTU8Y/gIsSfmCYX
	 R4/R8L5v4E4EuyS0zWMJlhzBb3YFcOZj7cyCw2AKpY0FmToZ8JsI/fs7mLtge1kCQ2k46
	 s7M+19DhZkBD5uW/G9if5pddG4VFZg6WvgmVEljUZ1F4olwpBBvqEokyRnqg56pKITAP/
	 9QOQpf14oOOFS/Cw7LJ0cpLR1psWSd2lCtm5E+ezDuRDFl4+xBxBm+FSPCBefMgcnarrU
	 /4mtANsN98ziS/FmDq+PmA4aqWhTi732eMmmnOe6B1X504yug5xUeMtItlwvIgKr4XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lXBC30Ns;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AF6D606A68B;
	Tue,  8 Dec 2026 17:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lXBC30Ns
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26B6D1F00A04;
	Tue,  8 Dec 2026 17:00:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749216;
	bh=cpTLdg4fNgrywZzV+zCtJ8/9uCT71hJQm5ZXAg+gsRw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=lXBC30NslbMWvh9ANXAWKyIppJw3zlWg6/Cq0eZCMgZ8zhtR2H5hlX2ECx4rG1XKn
	 2OZjagGFfTWkNeHRIeHPbGK1QWtwKeTlY3TmRS3S4w0Oxrdd0xA8SaFXWRfnrAFOgF
	 Up1SSYWZqhZLlBYVgshsKeV4h3TCB7hUwy/v5M5I/5URra3a1Pd4pNbmgosVzHn9Q7
	 vzPQDgeI9Mp9VX4OAc7w1Ri5cqJPaFxB/pHbZMkxOkBAB93fgAJAyXo8raETh/jlDe
	 zxkMMU6EcOAQ36wSD+GWo3ED//oWOlewlvp1FUeYMbnRxJlt5hvyj3FI0VKCr6wMlv
	 WGGAEqU6uIoVA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CAB03808236;
	Tue,  8 Dec 2026 17:00:16 +0000 (UTC)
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
Subject: Re: [PATCH v2] Bluetooth: L2CAP: Accept LE Flow Control Credit with
 identifier 0
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179674921464.1324336.8354763424044160968.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 17:00:14 +0000
References: <20261208-l2cap-le-credits-ident0-v2-1-780a8b035007@gmail.com>
In-Reply-To: <20261208-l2cap-le-credits-ident0-v2-1-780a8b035007@gmail.com>
To: Andrea Mastellone <artu72@gmail.com>
Cc: marcel@holtmann.org, luiz.dentz@gmail.com,
 linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
 cochcoder@proton.me

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Tue, 08 Dec 2026 10:43:00 +0100 you wrote:
> From: Andrea Mastellone <artu72@gmail.com>
> 
> Some devices let the identifier of their LE signalling commands wrap
> from 0xff to 0x00. Cochlear Nucleus 7 and Nucleus 8 sound processors
> do so while streaming over ASHA: they return credits with an LE Flow
> Control Credit packet (2 credits every 40 ms), so one packet in 256,
> about every 10 seconds, has identifier 0x00.
> 
> [...]

Here is the summary with links:
  - [v2] Bluetooth: L2CAP: Accept LE Flow Control Credit with identifier 0
    https://git.kernel.org/bluetooth/bluetooth-next/c/ebfbab77a6c2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


