Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233808;
	b=DJQESERQVkyyHWtaC1+iAF4S71m5ylzWIVh4JFXOEsMjPEGTGRYH/zaQpqjGEo2iOiuI
	 RhOTs8pt4Pse8nBDM9Jlfa41Yu9S9+doDD7OoEmdfxL8LvuyjEBAe/C0w/4gd+c7Q2HRq
	 T90BIqBMCbIQybJcJjW1bClt+XiBNA3Bu90Bgq3+GaQ/YhIwce0U80vcc0CMs0Cd+lPM0
	 weJg3345jxf+oLLguaebzmFz7tlPMP62O4hQe5qJSR5Cz+wieh6mJrnp4fvPtlpOFnT25
	 4ibf8gP+mmjCDvKND+yigQ6FIvtWyFx9yiQYBbkiMaootUpIx7LlE+D38xhMSSPgb6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233808;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=G2UIEVIute1RIry+X6dmC+h3wd8qA22CiLueAiK70uE=;
	b=I9biDOipP2LCxy4EhR5l/lS/lxHHBW4LZSfMi5zrT5P6sRnO82YZBgK0TxteuawvWll8
	 oGL+/VIHcojNuk9PiPNutn/rvjhwjnh5nJFHtzRrVAX77ZYwzP1yswxKwC+q7x3KrHPPq
	 yhcXg9Qdj9Db0ViWjVc5yE5E6C10NDGlOveNoEO6ftrwq6S9/UmIg3PE2KRpnPMHX+/mg
	 KA687RQYU8a9YVn6O3JBZKGvwyKYeYym9czLT2EWXfR0uTr0H/TtbwiNYLq9BXfh8j4X+
	 I15FozdSReCGmYTn9jSy8eCg2QXHXIIkg5Rq+LxQGJ7qhUGCG+AlxD3VgdICEUjncLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WT41cZPi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD0D0606A32C
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 17:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WT41cZPi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AAC81F00896;
	Wed,  2 Dec 2026 17:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796233808;
	bh=G2UIEVIute1RIry+X6dmC+h3wd8qA22CiLueAiK70uE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=WT41cZPiT6wgS9x9ixKCWstQhVKZuLPzTNBsDXTHkrN3AStKIKcR9iCTAzwWLKGoy
	 xDfbZnGxQYu42h16xyB9QjDVTaPAk3FMdB0cjd8O+tVD4yEEcOPHWxGQ7tEhj1sWKK
	 keVppMdnSYluJ/+5O5mQ9qPzBSXgxXO5xNzIAM1Qi1xoUwud6pmuq0NJYCS1VozmAZ
	 nXVZHUCJ39IrrGqb+ixcmverPWCJcg14tt4MB+Yr2OOBKbNJhj3Jnp3u+pXEamghjA
	 rsFQ925OxnSbs0FazioE2KWw3VSsibx6ZOfzFCWvCP7Emdp2pGtXEWQyL8yBictGnY
	 IP5DcJ8g015IA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 7177B3808236;
	Wed,  2 Dec 2026 17:50:08 +0000 (UTC)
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
Subject: Re: [PATCH v1] Bluetooth: btintel: Gate UEFI configuration on GUID
 lock
 status
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179623380699.2098082.9429983511476740214.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 17:50:06 +0000
References: <20261202093338.1146511-1-ravindra@intel.com>
In-Reply-To: <20261202093338.1146511-1-ravindra@intel.com>
To: Ravindra <ravindra@intel.com>
Cc: linux-bluetooth@vger.kernel.org, chethan.tumkur.narayan@intel.com,
 kiran.k@intel.com, luiz.dentz@gmail.com

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Wed,  2 Dec 2026 15:03:38 +0530 you wrote:
> The driver reads DSBR and SAR settings (BRDS, BSSS, BPMO) from UEFI
> variables and programs them into the controller. Currently only the
> BRDS and BSSS readers check the platform lock indicators or verify
> that a variable is read-only, while BPMO only accepts a known locked
> or test-mode indicator and DSBR reads its variable unconditionally.
> 
> Resolve the connectivity UEFI lock status once per TLV bootloader
> setup, matching iwlwifi: prefer the UEFI GUID Lock Indicator (GLUI)
> when it reports locked or test mode, and otherwise fall back to the
> Bluetooth domain entry of the ACPI GLAI method. Route all Bluetooth
> UEFI variable reads (DSBR, BRDS, BSSS, BPMO) through a single
> verified reader that rejects variables when unlocked or when no valid
> indicator is present on x86, and on non-x86 platforms with an unknown
> lock status accepts a variable only when the firmware refuses a
> rewrite of the same data and attributes.
> 
> [...]

Here is the summary with links:
  - [v1] Bluetooth: btintel: Gate UEFI configuration on GUID lock status
    https://git.kernel.org/bluetooth/bluetooth-next/c/7ab45eddbe7d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


