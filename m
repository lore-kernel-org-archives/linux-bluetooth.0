Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749214;
	b=LCa9R81kndi8OjNqvrl7lXGYp0c0SY8ndRCSKsoOu9KjD2Z8vxmzGeTqM/u1ql1xKkua
	 +D4+AGJvMIB3SXjeQ8Lybt9JCQ2r+uq6P4rERuBhEZCXAjOSH1UCHohcFIMGlPtJJL2ly
	 HS1FFHnM2Z1RnvIiGJSN6TFSQbBlsOiSIs1kMqUu9sr2+cQToztSgoBpQ5EgdA/eikGz+
	 KZwFinKkynIU1atpYTJgiTm5bEyMCasIGEnVDcBo2Oaqj8LD+WfLFIJ48yugdw0UOmRMA
	 57Wjfnuc+kCjoPs9Ehu8s4Wn+sW1HXHN23FoZ+wRcl2Xnei1iWc8NTtyEhhfPnK6U0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749214;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=51IRSWZ+lLtPTLAWhutnGMbsOipJAM8HeQcOWwyZq6M=;
	b=ria718GviRwnwVL6E6CO8G6W3YhG8omQbPIOdPuOb5tSGJPZxLBWcd/KaSdJutbTJ9Tn
	 u/l1cgS5H1BHy7MP/CdkUSygnxfg/2lVeVZM2g3AbACVMzYSBo+EAesSduwB6hl9mgcYg
	 LiVH5RR3IXvo9J2qCtGbnmYwxL9MZwNbTrM9BnFgDi814r8umxX0pq/c7Lza48reX3JEm
	 Q7W/uoJRInQvoj2z7DOVoO++oMQn2PJWp/hVIFbk8c4TelgICZfNg7sqOXEIq1FXHSFkH
	 V/KumAJhGV0E+2z3pIJ9kzRmGjAjt2C1OWAxAfVvl0WrpEI3X6tnGTlp8ZgZME3K03Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GMgB+gu5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C61606A338;
	Tue,  8 Dec 2026 17:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GMgB+gu5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A17201F0092B;
	Tue,  8 Dec 2026 17:00:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749214;
	bh=51IRSWZ+lLtPTLAWhutnGMbsOipJAM8HeQcOWwyZq6M=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=GMgB+gu5pyVoLxT5Qlzqd4Pj/2jD3icivjUl/hyUsLUvuSgSVO2YpYa+7hZTkj7mN
	 kP7mEaURT7QDJghNJzyHFH617XBirM6FKJZki1N2stQjDBPOj/1I/wQWHpdG9GU2bm
	 9kE26wfTwZ5E0jXxo/22DhM4dZfYb18a78eg9DVLou++1W7ngL/ltAWFw34wifkRfF
	 xDOwiUeI9JyPFrRSnRdIt9jbo/pCtbrUL9G1cVaLpWNrdTtLiXMtWkAfdbnTuYRWge
	 7StDNKiay339zDRfAK/Tu6pRb1njDsFP5WoDjFnjt2PWfWJNHVzrYBqwkPMOvbhYj6
	 AjjWhiAfjz9Bg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 9699D3808236;
	Tue,  8 Dec 2026 17:00:14 +0000 (UTC)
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
Subject: Re: [PATCH 0/3] Bluetooth: L2CAP: keep queued frame and ERTM state
 consistent
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179674921314.1324336.1460321304150019782.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 17:00:13 +0000
References: <20261208063141.40033-1-enderaoelyther@gmail.com>
In-Reply-To: <20261208063141.40033-1-enderaoelyther@gmail.com>
To: Zhao Li <enderaoelyther@gmail.com>
Cc: marcel@holtmann.org, luiz.dentz@gmail.com, martineau@kernel.org,
 gustavo@padovan.org, linux-bluetooth@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This series was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Tue,  8 Dec 2026 14:31:38 +0800 you wrote:
> Keep queued L2CAP frames and the ERTM transmit state consistent through
> segmentation, transmission and retries.
> 
> The first patch snapshots the FCS setting before segmenting an SDU and
> uses that per-frame setting when reserving space, recording metadata
> and sending or resending a frame. The second and third update the
> queued frame and the channel in the ERTM send and resend paths only
> once the frame has been cloned or copied, and the second also removes
> the appended FCS when cloning fails. Patch 2 builds on patch 1 and
> should be applied after it; patch 3 also applies on its own.
> 
> [...]

Here is the summary with links:
  - [1/3] Bluetooth: L2CAP: preserve queued frame FCS format
    https://git.kernel.org/bluetooth/bluetooth-next/c/e9f242f7e36b
  - [2/3] Bluetooth: L2CAP: keep ERTM state when cloning a frame fails
    https://git.kernel.org/bluetooth/bluetooth-next/c/84028ab07e3e
  - [3/3] Bluetooth: L2CAP: keep ERTM state when resending a frame fails
    https://git.kernel.org/bluetooth/bluetooth-next/c/ad320e2d291f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


