Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679008;
	b=XeH78743D02n61fRjZNMFrhYL4fUeuvDjHSlWgfLJg0hZbyo4qmSdcq9K6ooTyPlfgBh
	 cR4BJ5U1zMC1yp3pngSagbqO196aUTmEomBulP27pwroWWah1UhumUOQ5sv+1pobIhAsK
	 Tp7mjZpbHtJby+xCUucAxYALN+G17IkL1ehvM3NGhV/7sCRL0VC2KUWSzAhgz2rbC+/Md
	 iINzkMHkWM1TdBmhVxvBO9FiJuZojNnwNfeB/rsTS6x93KLdmMEnnyzIhV8hDmEBxyq8L
	 jXXq5fzHlmeWSXoezEbAjXl6hOJTeB0/vvcV9j1oAzJE1t5zoSy2BnqAZLnCnoxtEUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679008;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=qOiBCmPr+z8qGxqNBBb6fiX0xz0GYiLi6fChftzuk5c=;
	b=NOQhgDlfIH174rMqQnUk2uXyiPU1PJWJCOYCqW+3f9RL9WstDP/rAtY/RLOKOs38i2jc
	 f4+5zXue+bhZF2BCCVN8RObkazwgr5YUfxzR/fDUepGL0e01pSQvhUvxfqrBA0GUA+bV9
	 DFAhKQYs7f9Xn8Tgya5yZdxzasZR2rzUU7J3+rtJc2jXu3zCfs5u74lb2Wl3WT2MfsDTK
	 oZmnjgy0XuUqf4bYncw+ngb9DRQksG5rGT7X0HnKF36eRGnbmGnqcbOO79jhQra8QOWKI
	 pkdgu6D1P5vzwzhzLiV3uUZwJ+g1y8GGEQUMkkdatHbb9r1CFaS3gX1nk/9ozEMBPVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIG7UoFq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01EB8606A335;
	Mon,  7 Dec 2026 21:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIG7UoFq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FF3F1F00A04;
	Mon,  7 Dec 2026 21:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679007;
	bh=qOiBCmPr+z8qGxqNBBb6fiX0xz0GYiLi6fChftzuk5c=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=SIG7UoFqE3X6cEGXGKoACANRlmcx2kyJ/JgD8bNAIp3V6FSlTuK8h5TtglTbOKMiw
	 b+fxTd0NA41h24a1cebecEvrnzffxIIXmjyXC1rNe2EISSq26oex3usA0AkXeZ9awp
	 ZLojxc53m+oz/DRHD4j4S6Udp1PZngOfGdJLg8VHYn8lwK4Vs3vxhyoZISVG9aNupy
	 u/Vm19VDLEUS/E7+ngjHTnPNIs14tDbIVgHUOW41YqFY81K1FdiT/oWlx8M9RgNprs
	 cQuQlqxcvlxibu/J+VGEHSvhdjr7kV2fPnxxCl7y0yRMAI1NWbCcpqDhqeiHTWfvdV
	 nYgNdpbHwLUuw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96AFA380044D;
	Mon,  7 Dec 2026 21:30:07 +0000 (UTC)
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
Subject: Re: [PATCH v2] Bluetooth: hci_conn: fix use-after-free in
 le_conn_timeout()
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179667900641.271656.369411717594819800.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 21:30:06 +0000
References: <20261207065313.506-1-luob87709@gmail.com>
In-Reply-To: <20261207065313.506-1-luob87709@gmail.com>
To: Bin Luo <luob87709@gmail.com>
Cc: marcel@holtmann.org, luiz.dentz@gmail.com, apusaka@chromium.org,
 linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Mon, 07 Dec 2026 14:53:13 +0800 you wrote:
> From: Bin Luo <luob87709@gmail.com>
> 
> When initiating an LE connection via directed advertising,
> hci_cc_le_set_adv_enable() and hci_cc_le_set_ext_adv_enable() queue
> conn->le_conn_timeout onto hdev->workqueue without holding a reference
> on conn.  Meanwhile, hci_conn_del() only cancels conn->le_conn_timeout
> asynchronously via cancel_delayed_work() before freeing conn through
> hci_conn_cleanup() -> hci_conn_del_sysfs() -> put_device(&conn->dev).
> 
> [...]

Here is the summary with links:
  - [v2] Bluetooth: hci_conn: fix use-after-free in le_conn_timeout()
    https://git.kernel.org/bluetooth/bluetooth-next/c/39af9c5c20a6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


