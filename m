Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572608;
	b=Vmjko4n8mxfnoUDs+M81DiEXT2DPaxFEkuYNmTd8vV90D4LrBktnRDOEp1lL7f5niqKe
	 rijxY5mIdBDl5cZm+SEs2T6W0vueH1oVbQcDiUvKArht395kgccg7VBqCr94SFYRn7Z3W
	 inB1irlokWn+GWn4zpPHp3KJ6HDKx/HIzxpsqZcr/NEw88IYEwW7e1ro7krHbIwW41Xqy
	 qgslvjYnxygdSN+9HZ8YqZ7tl4C++GqKv32lRNqjUNtuEuDnWh7onADI0zyjJe9iBhVcu
	 BJP9jejzLvPZuRyqW5OtOWT51gOI+KM9t2jCmMAqoBgejj69ouCXqlboSNvwgoyMGLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572608;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=sgQz6Ep4oqGOf9Stnz8GHug7HsNzqjkceQ8tGwpZ0/o=;
	b=yzDsYUAIQFjijF43HRuzV71/y77tnPHnYuBwfKCCkLBaC/F1YTRdnD7UvmfFTbXUtgc/
	 OGRGJs0lGqwDJbcuscraHXmWw/LH3Y7gNt6J/fIuc16cLn2Otff6mkiXhTv1G/JNx/Llu
	 z9skX5yuDqp3BVVYwC5V+KKWZignpqZFufw9fFJ7UJVSgSStkeQ7KmWV0ifpECBozMGBD
	 quZBl8notjJ2rwTmtiYeFFqfM8F689CgoC0CWi/knuct+pxMmvasUCrvF0p+JM68idYHM
	 1M7QXRz7vTB5qwnlo68UCrr0KfnlVEhVst6+ws7tSY13nD3tnIgkeOEn9prXcoMs/Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DI7nhaQu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F4C606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 19:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DI7nhaQu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0925A1F000D9;
	Tue, 29 Dec 2026 19:30:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798572608;
	bh=sgQz6Ep4oqGOf9Stnz8GHug7HsNzqjkceQ8tGwpZ0/o=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=DI7nhaQuNNrLvhd7yQnsi6//VDTZ0RUHjyKireHaPePuNYCDhLeMhXEosuBpL68WK
	 X3fhOuvfuZPyLh+dPfAD1v/OnquQ869RQyEQ1Sm/l11/laosT4aUKHyUDAmkuYuY3G
	 q+IO6CkuJd4li1VFFt9zfva4Yp+9Xl0bZPtj4CoQOr2rE7FpLKRsLEOt12/manMbdW
	 e2FtciB+8r4DrOwvu+5HYCR+gOp8wtHcEWMJEp7l85l//HBGPUpuB7YmU9AlzXl9rF
	 /H59y4Evk7pkK/weeEkxqa1AX+EEeaePW7Pe8r3fv2OMEiEhFyZ7MiNKKvYJ6hYtOV
	 OzRdOf8wVW1Eg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3DE8380820F;
	Tue, 29 Dec 2026 19:30:07 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ v9 0/5] client/btpclient: Security Level reporting
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179857260654.3020470.4902156687926592770.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 19:30:06 +0000
References: <20261221162142.1373440-1-frederic.danis@collabora.com>
In-Reply-To: <20261221162142.1373440-1-frederic.danis@collabora.com>
To: =?utf-8?b?RnLDqWTDqXJpYyBEYW5pcyA8ZnJlZGVyaWMuZGFuaXNAY29sbGFib3JhLmNvbT4=?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Mon, 21 Dec 2026 17:21:36 +0100 you wrote:
> Set org.bluez.Device SecurityLevel and EncryptionType properties to
> optional so application can access them only when they are meaningful.
> 
> Send BTP_EV_GAP_SEC_LEVEL_CHANGED event from SecurityLevel property
> changes once the device's services are resolved, matching the BTP levels
> expected by auto-pts.
> This reduces connection time for the BAP tests.
> 
> [...]

Here is the summary with links:
  - [BlueZ,v9,1/5] device: Provide Security Level props when kernel supports them
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=31ec0a961287
  - [BlueZ,v9,2/5] org.bluez.Device: Make Security Level props optional
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=4e1adf877a66
  - [BlueZ,v9,3/5] client/btpclient: Add BTP_EV_GAP_SEC_LEVEL_CHANGED support
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=613ce40a36cc
  - [BlueZ,v9,4/5] device: Reset Security Level and Encryption Type on disconnect
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=35f6c5e0f2e3
  - [BlueZ,v9,5/5] client/btpclient: Suppress duplicate BTP security-level events
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=51e6460b50d2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


