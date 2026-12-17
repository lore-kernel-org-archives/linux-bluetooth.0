Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797475806;
	b=P41lLTyMVGjQVETZgIrxcrP8IRdPu8JOe6dYuB06xwDTsrmWwpEa24ERjjbIAgEHDJZn
	 po0j7VSA9iqSfhYGDpQO400MbVmiJ4AGMxZ0QTcSaiocfT6hevHjtDCk0e8Zi4Lqhy/F0
	 fLYjtTcezWbLjeewgIfqu6w5+YaRnCilshqOtQHhVkREqrHTEuqYwdx0j39l8msgFOHe1
	 yDn4pPu206j9mqIzO6XXaTqLpUlUf4xB29jCh/jyY+zurboxQ1Zv1ti9u+BiQsUhN+FOi
	 bvLNJmWgtB/H2ZIu0hvjWDiw+Z8iBpYhk4hYf+Lkh2u6WVM5x4epLa5nXVMz86sRu7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475806;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=iDqpM33AM4UQY36q7sXbL5DqT2uXa3sVOcKvItCqlFs=;
	b=vuFSxdO3favt+SUGUXehwbC9dy+9qpHndyONoCJhiZf6Zy59hVWogAVEtdtuFcmRrwY6
	 ckC858Pj3NHxkzvAYVh1tvD3g0bee/ku3GFKO2H2qRbdFuwLybYYEKALnxX5jkXcWKLl7
	 XFIJdRdSLPMhHYQB94z3k1pEpZ4kb0zi7GJ/qFiH1S7Lxa1jOboHaA/N0b9ZfkkS3hJOi
	 M+v9W/VSYigGgy1i3+7PtBbespRtt2fDQpFaNG6fZC4SCm9RsDpTz3gpHU3No0IKgvIwk
	 youA42gAK4VWA02Ivz4GGkPc8UyLY2+mB/n9zu4JEs5/uvSSBgX+r0c8nAWbPrErqOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fJJkuVcQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA871606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 02:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fJJkuVcQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62A9A1F01564;
	Thu, 17 Dec 2026 02:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797475806;
	bh=iDqpM33AM4UQY36q7sXbL5DqT2uXa3sVOcKvItCqlFs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=fJJkuVcQrM+T18uxhc15xxke85I/Lx2tQNqjIJJa9bwKvyOS5m0CTOuAG9K6xSgJj
	 GMm1oKzbYZFpVAwwOlPYvHz4NJDlvAFPiFOIBCxofCkWfwbarImxRClHEG0Bas1cUe
	 i6DNDStkXRWlGdpIUkRRxwpGaLehWx8fO+5Uyvj1TUDgZaMkKquALDL04F/gySCnBE
	 o/wjC9NmzYw7RDrclRpXhTvhfoaFw+s9A9iCWpA1uh4iSqPPSzJcIVYFEx4icLWl69
	 nI7WuLT5YKV8hS/O7vzS5q00nS4L8RcyT6jPgerhwBcSjXBATLg/ANtT9NdjSLb5x6
	 vjqXLuhvF4TvA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 599FA3808236;
	Thu, 17 Dec 2026 02:50:06 +0000 (UTC)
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
Subject: Re: [PATCH v2 0/3] Bluetooth: Fix discoverable timeout handling
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179747580515.2077775.2727072935618350723.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 02:50:05 +0000
References: <20261216210756.369575-1-luiz.dentz@gmail.com>
In-Reply-To: <20261216210756.369575-1-luiz.dentz@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Wed, 16 Dec 2026 16:07:53 -0500 you wrote:
> From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
> 
> Expire timed discoverability when entering suspend. Cancel the timer,
> report New Settings and update the controller before pausing it. Leave
> general discoverability without a timeout configured across resume.
> 
> The companion BlueZ series documents the policy and tests it with
> mgmt-tester.
> 
> [...]

Here is the summary with links:
  - [v2,1/3] Bluetooth: hci_sync: Preserve errors enabling legacy advertising
    https://git.kernel.org/bluetooth/bluetooth-next/c/ad189448a37e
  - [v2,2/3] Bluetooth: hci_sync: Cache legacy advertising data after success
    https://git.kernel.org/bluetooth/bluetooth-next/c/e3671e6b14ec
  - [v2,3/3] Bluetooth: MGMT: Expire timed discoverability on suspend
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


