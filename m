Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270013;
	b=JrovNu7O6PxBpcG1LwETnxHhsjKmeuTWMb2I7XHzape6rqlzwMsJMpeum7vzKkaNecu9
	 vxL+P4cL54bLjGAweP7uqNsi4y5B5ACumN+bZds7HPPP+60Qn9h9vXgx7Uay5dwgupQ5k
	 GLhAwCiejoASQvaPhuLtGidOIIrrE4hmZtGOzhoxqRw5IbaIBUuPQHDmIzYrMETcY+D0s
	 TXN7JGojZW0rPWS7fX7HW9qQVKVIIDvqRTykPNsX4h0CJdMb1F09FSyrHCLwDEfufbFNP
	 UjQb1aA6ZRzfAyn18aC2e2uhl9Pr7q9Pts2Y4DyO9Upnt7bB2WR+Q9HD0r/U8JEWbbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270013;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=M8TmJUiZJFXi7irTv9EbqC+glmOtajJkw3i322C3KkY=;
	b=gREi1Ojh0XGRAL+ke6yrvVfc2QfPUbGKShfSdeFRM5jekIrVLXwfCEaeXDdoGCTZaFp1
	 pF3+d98e2AELDYikP6iylxNcEp5BugXi6YQ7vyCZmQjR+hWeXtclJQi+vExo/RruajDBQ
	 kURgveE5bCMFQLMpeNbQceNaAITKRDT1lT2p2IFOr+l+1cDm/Pw5ZE5QQo5f8gPsmmNme
	 RJy3Dke5VoPh5cIGaAsHBUa6Js59nKU+wyTMqOcRhczBFUNJ4czFov0YrpVBJKAsO4vws
	 akWhx0GG30Ui+cyXwvNorS9FVVbvoAbozjJ9j7iMIxWvMAIT+bH9D7blb0rYwgOdjkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HwLCsXAn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE83606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HwLCsXAn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC8EE1F00936;
	Mon, 14 Dec 2026 17:40:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797270012;
	bh=M8TmJUiZJFXi7irTv9EbqC+glmOtajJkw3i322C3KkY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=HwLCsXAnnx4Pch3IRArkUU8g+y9SwAmLLyTAS64qOkhF06mNN2njUS4GESRb6+uXW
	 vtQDjS5kSRVyDXlrz/qirLzNEcR4BVHp8sYLHdw0lmhaSVCiJjvF/qZ67zdixXCvVa
	 KbOCZbhqJwywC7qRnH8WEP1M/VuHeY+AfODXDXkLBU3q5ucUphDJnm+gBEksLCeOCj
	 paQ7+Hqqma2lXHcUnlfiGk+dMFhLqyjnoWTWgkxC2yJ6ZjzT//4ag7oQ/wLkfak7TJ
	 i2NUTRUSiW5oxwZ+YMMT/pGcJAIg3zfahHCN/1Mnm00RX9lKccQoH3jyj/Sl5AIYSf
	 iZ5KxS9l+/kxw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BF338068C5;
	Mon, 14 Dec 2026 17:40:12 +0000 (UTC)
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
Subject: Re: [BlueZ] SECURITY: Update security policy for recent changes
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179727001141.3080375.13735456037145133902.git-patchwork-notify@kernel.org>
Date: Mon, 14 Dec 2026 17:40:11 +0000
References: <20261211085830.38120-1-hadess@hadess.net>
In-Reply-To: <20261211085830.38120-1-hadess@hadess.net>
To: Bastien Nocera <hadess@hadess.net>
Cc: linux-bluetooth@vger.kernel.org, mbenatto@redhat.com

Hello:

This patch was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Fri, 11 Dec 2026 09:58:21 +0100 you wrote:
> bluez will now exclusively use a single CNA, prior to advisories
> being published so that:
> - CVE ID can be used to identify security issues immediately after their
>   public disclosure, with no gap
> - the CNA can be responsible for disclosing issues to third-party
>   distributions, freeing BlueZ developers of that work.
> 
> [...]

Here is the summary with links:
  - [BlueZ] SECURITY: Update security policy for recent changes
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=d7919e260bfe

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


