Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400607;
	b=tLNLuE+Z46WhplFZcsHz8or+Og/JTQwH9L4NR1QWxF9fAWSF533uDyFktLfy1Jj81KTw
	 AaO3WD6xpQHrZHp0DmqHKBb08tE1qtJ95+l3N1i5JHG/adaTaOtboySXM3lPnipWAqLN2
	 TPfWiJcRGi/leFU7lHzvXbiuYCDOGXav7S5p+KwSWXCbPOx56WJkgUX1qaqXn83TtoH5o
	 nXf30ir0iHNnT7x/vaCT3xFFrYB06pcoU0fjD/AWHPEUO6uxbERPwH9dg+TCavz8BX2mZ
	 HZ35SDbCarY1EUBCZs5eWj7tc93R7d/gc7jwLgfn444mP8Ibk//owHuSrIbHqH2OVJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400607;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=VMTgAhQPwaY3yvj+33LlJmV+C9tWheuVDpecqNQvVQg=;
	b=limy+VB1iDofUcFMK55BZcSUTw4FtOEdMb5fcy7+9ToDYw9bEkHt6dUZybTLa+hIHJbl
	 ndUmC3PuV0lEJ9+rcXeVXgWQml5H62OxXrvsWh6orQgQ/e1APelXcZ/CdqmSkX8pWgrwx
	 Q35xTDrlvkLHOWpglWpswHzzp55bWJombbn3T8opX1ZOGxI4mFFJzBArCooKyRPypI5/s
	 1TXx2rVhDg8ztLVw3SKLF12bUV0/BHonEGIN3YsFhPmG9blrCl2LzgR0cfGypRFdlTuuY
	 wzZm5qK0Zwv1RaAQozFPR6m+CKYi9hVzOr9YojrKBu6Wdyqpm/IguWHkK/KM7x7QpYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TKWO9J0o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F6F606A322;
	Fri,  4 Dec 2026 16:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TKWO9J0o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29D121F000C2;
	Fri,  4 Dec 2026 16:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796400607;
	bh=VMTgAhQPwaY3yvj+33LlJmV+C9tWheuVDpecqNQvVQg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=TKWO9J0odsNvgkBJqu97mxdruIvaxDxN7LeBV+sUEic7R01ys5YYe5m7O9O7q0jeM
	 y66a+CW7xyKuYzH/iQ0Wtkx2CEZVTFDBFeQQS5kJvxHpnvIlB2VWe+CCHbxdHsa3tj
	 iEEwvvn0vcQl58YvW2B69DauoUEMcQaxvMSW0n9gqNqKj+6CP2/PPf8ltQEOPCssoy
	 LxIDWguSMIPRGX5EWPgexGtfGRwmzKfUcRKsx+Bsup52p4PKovvKOpKHYXfgfWmJ0M
	 eN/zRkT2isF21+aWdJKSkZipa8HWUol5RZmd2Z1Mog8FT8SELu/Td4GMQArfuugIDi
	 JmkGico6EP+gw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CB3B3808236;
	Fri,  4 Dec 2026 16:10:07 +0000 (UTC)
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
Subject: Re: [PATCH v3 0/2] Enable bluetooth on BeagleV-Ahead
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179640060590.1250723.3545398333493615094.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 16:10:05 +0000
References: <20261130152100.164892-1-thomas.gerner@muenchen-mail.de>
In-Reply-To: <20261130152100.164892-1-thomas.gerner@muenchen-mail.de>
To: Thomas Gerner <thomas.gerner@muenchen-mail.de>
Cc: marcel@holtmann.org, luiz.dentz@gmail.com, fustini@kernel.org,
 guoren@kernel.org, wefu@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, linux-bluetooth@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
 devicetree@vger.kernel.org

Hello:

This series was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Mon, 30 Nov 2026 16:20:49 +0100 you wrote:
> The single board system BeagleV-Ahead uses a Ampak AP6203BM chip for wifi
> and bluetooth. Wifi is already enabled for this board. The bluetooth
> module of the chip connects by UART and PCM to the TH1520 SOC. The PCM
> interface is currently not used because of missing I2S drivers for the
> SOC and may be added with a later patch.
> 
> This patch set enables bluetooth.
> 
> [...]

Here is the summary with links:
  - [v3,1/2] Bluetooth: btbcm: disable read tx power for BeagleV-Ahead
    https://git.kernel.org/bluetooth/bluetooth-next/c/878acc0cafde
  - [v3,2/2] riscv: dts: thead: Bluetooth: Enable bt on BeagleV-Ahead
    https://git.kernel.org/bluetooth/bluetooth-next/c/c682d192a77e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


