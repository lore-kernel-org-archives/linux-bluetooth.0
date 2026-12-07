Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679009;
	b=UrSC/lgqD0lKZEvKv5udWrULn5/hoJmuymMnz1hMEpIhwT/rYSaiRvzvgMVL2y0jAm4u
	 um+ZkRgjstQKfcaJDqU1v96EAHwQ0BRbFowGqIAHo/mKTmA0S2ciVI6hVEJofzrxJkgbr
	 jPxNqp0xXYFy19uPi0NV8NDbfoj8D4raNUmBnSSnoUgjP56dRteCC+dD8a0wdYUPoUJ7Q
	 W0n/gmfXeG0A87FI6YfybSjA9H9YfagsagLeIgF15xBHyY/Zh7V1DO8UI1eYDKPerwf8s
	 /C3S/20PChGyUCvAEntR1IzMJJe7U1GvUGBRVGuxQg5mW2VMKfK/rbF+1VE31s6cQdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679009;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=5ePbb8nCreeKkyeOG8/IttNGZE6q9y9oHSU+7V3cby8=;
	b=hTx67VH2mYA4/AjO68UivAfuNrKE/MSQtQdDYgP5vdwSRtbJUE884nr9idDMiI2IgnUS
	 hnN5Q8WBBU6zK89jxrADrGJf4jHxDwbllbWF8VYYPti+IHUA9pYi+k27Hw+1rxXAQf3mO
	 7qSmfurq+wVbW1lBDl2gb1vrkcti+bPMw4rj+B2H9qmuAmU2s3E7g5DjOHmAR03uBgOAY
	 WWJcv/2GHEE1sPESBv+ajmkhsRFNL9nzLPmbIL/vEUrDbfd+qf5j3NFcMSjPEk7ruCZUO
	 we0mSWGHvLKiNpPqPGXDYVR0zKX6PEKNLaLAnyT5k24DqXeQjibz2Ka7nH/Pa+N0hqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eGUjKfeN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A769606A695;
	Mon,  7 Dec 2026 21:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eGUjKfeN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2615E1F00A04;
	Mon,  7 Dec 2026 21:30:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679009;
	bh=5ePbb8nCreeKkyeOG8/IttNGZE6q9y9oHSU+7V3cby8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=eGUjKfeNzrqDNnxFwhLgchiKKjkRIK1mUHy93q8SvA1Dm9r7XRwqW223ZSEtFD3C2
	 hMY5v71PC5bWloZBqTAp5Yct8Sh5CXcwKtCoro/tTIii2Vu64j23+RVMs4UW1qFVJj
	 2tAYNR4mlpU6QKxr3S4NUwWo7UmoIbViGRMuBbp1OUuVv5fB+HhSS5K6t+wcwz2a1n
	 sMVuJc5le5Y4NO8uUSf01d/UqEiQrai3CMzpAy2Rafx207wEYP4tGg8M/e4K6cPUNH
	 CPdvKZkI6ffoe21U3kaVWkDLQ6L+O4lKCDHq/vWERkubkaFysy9U++GDH8FGZjUku0
	 qOCEVtyxYn+DA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CAB0380044D;
	Mon,  7 Dec 2026 21:30:09 +0000 (UTC)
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
Subject: Re: [PATCH] Bluetooth: btusb: use dev_kfree_skb_any() for deferred TX
 URBs
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179667900764.271656.10466163023371668185.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 21:30:07 +0000
References: <20261207084757.80347-1-ahmetbilalyazicioglu@gmail.com>
In-Reply-To: <20261207084757.80347-1-ahmetbilalyazicioglu@gmail.com>
To: =?utf-8?q?Bilal_Yaz=C4=B1c=C4=B1o=C4=9Flu_=3Cahmetbilalyazicioglu=40gmail=2E?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org,
	=?utf-8?q?com=3E?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: linux-bluetooth@vger.kernel.org, marcel@holtmann.org,
 luiz.dentz@gmail.com, linux-kernel@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Mon,  7 Dec 2026 11:47:57 +0300 you wrote:
> btusb_resume() calls play_deferred() under spin_lock_irq(&data->txlock).
> Commit 0aed540213bb ("Bluetooth: btusb: free skb and setup packet of
> deferred TX URBs") added kfree_skb() calls on that path: in
> play_deferred() when usb_submit_urb() fails, and in
> btusb_free_deferred() for the URBs left on the anchor. kfree_skb() must
> not be called with hardware interrupts disabled.
> 
> [...]

Here is the summary with links:
  - Bluetooth: btusb: use dev_kfree_skb_any() for deferred TX URBs
    https://git.kernel.org/bluetooth/bluetooth-next/c/b4ce41ecea0b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


