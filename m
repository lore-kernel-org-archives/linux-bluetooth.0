Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749217;
	b=LwK9pDnqzwa7FSyY6Jp9BKzLJl3srqFa5/UX4FHQltIkrNr3+otx36wHtYBQJlTDobJn
	 yUWdzI6bmNIGd0FjFUux3jH1wkju0mihVL0u8iUA3IZhbdTzFfOLyYc88X28lgMGsz5CC
	 hikZ+Uv0B/RDNtw/zbd1uJ/9wFfmS7mI4nP+tpE/kXk6qDqp9SDe5+hyNDGfHDvdUA1Yf
	 YWdmBUWwI1hjpQmZ7I9w1JYwSov7Mxjh9n8OLM6tLPCYC1MwMPGXbTOCDLrhC1Q2wpAZH
	 hvvOo0TS0qwKumvbC2kKp7WpRxPwDZSkzOM2TvZvr0kN5AmWP/DnXbnxUkB4ZNLQn5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749217;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=3RKVaWp/B1z1F9k7ZPg/1wVLQv+icdlQ0YCQhqbnkYE=;
	b=Co5nakGGGj7+Zxt8Zj5wgA9/BjVW1R2lUeYwLF/6t25UnMqHsKsg+TrHLgbZ/eUjeOQl
	 djYC2+TxIhQPsXamUEW2KcvDirKSZzgdO+KQGedwNOCUgpYja5sgIheSZcjDix4l+Fcn5
	 mJA4hcwkxcOGxNbIlqfHfCYrOkUjfAD8WnZ7RK7qIaEXUY1tMqdkBu0qdA+o81KZonsTL
	 3tixuq3KYS/HZ8m21Y/6xW5/fuUBNG8vD5QYEnSzKdwjlCelTDhiHEyYVWEoSaarOuElb
	 W00rPGWvZ8c37kDFGjioR3cCMTL/zVvjcPGiuWrgp/lvGne9RS6gdWoDHFL3W15EjdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HLzAmb3V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD04C606A6A1
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 17:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HLzAmb3V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB7A61F00A11;
	Tue,  8 Dec 2026 17:00:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749217;
	bh=3RKVaWp/B1z1F9k7ZPg/1wVLQv+icdlQ0YCQhqbnkYE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=HLzAmb3V+RA8+6Z+B89ynL6fRKNrkTPpR9kEY3XhJuy/tZPowkwgefuF+YKXT36hj
	 W1OkEKF9rcmoOvA2vv5Ls/idGR9g+y7k+sF+a1LNjmfXIHJ48Z0vHeX3L0HZXIMelG
	 KqcwbT8pASYlYTjjXovwgStDer31qFXgfeTuWlqSnK3UQzOZjWmZAwkvBbTogje/Mt
	 FT+gD+cthSiqkEUrAdvGmyy3MhpcOT2NYOhNz7LWmzuEDxcQ7U663ijLjvVPFnz7bH
	 1Hs0V8GeaCUGlgKqth/3VlDuYnN6ZJz5e4maebOm8loZEhVWiLCWAPnCnge9R/+CGm
	 7sEyYMvbSEHKg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96AD23808236;
	Tue,  8 Dec 2026 17:00:17 +0000 (UTC)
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
Subject: Re: [PATCH] Bluetooth: hci_bcm: fix NULL pointer dereference in
 bcm_set_baudrate()
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179674921614.1324336.336789190830703947.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 17:00:16 +0000
References: <20261208095219.613050-1-islituo@gmail.com>
In-Reply-To: <20261208095219.613050-1-islituo@gmail.com>
To: Tuo Li <islituo@gmail.com>
Cc: marcel@holtmann.org, luiz.dentz@gmail.com, linux-bluetooth@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Tue,  8 Dec 2026 17:52:19 +0800 you wrote:
> The bcm_set_baudrate() function dereferences bcm->dev to check the
> no_uart_clock_set flag when the requested baud rate exceeds 3000000.
> 
> However, bcm->dev can be NULL when no matching BCM device information is
> available, resulting in a NULL pointer dereference.
> 
> Check bcm->dev before accessing no_uart_clock_set to prevent the NULL
> pointer dereference. When bcm->dev is NULL, retain the default behavior of
> setting the UART clock.
> 
> [...]

Here is the summary with links:
  - Bluetooth: hci_bcm: fix NULL pointer dereference in bcm_set_baudrate()
    https://git.kernel.org/bluetooth/bluetooth-next/c/e3ae0ddc6967

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


