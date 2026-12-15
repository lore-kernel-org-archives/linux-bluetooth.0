Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358206;
	b=LNyLHMBrsNwUy6oHNhuw6SMLdHbaS9Cj1Zyvg27hk8BgFOYX7ozHilrTjltTvfLjzTpN
	 wsxfkcXwj/W8AGs5olkDRb02JgCyYDGP8POsmA0kFAEPsw1AhMmZ2oNkdODfZanEd2ooe
	 Qi88J2ueu44y5izUrnZLPdJqfS7/KGLn5cPviv06rDb8U8CtRl+eH9oy1o8bkFBvypXdb
	 vhFUdR+itTKcadl53wmQTxjm+vDkjwqK4OIUZo+zJjJJBqTzJxEUo/3pQqBX4J4+xKzKQ
	 scV+mNwu2I/aETeLT8Gj5twklsaHLKA4dREf/V33Hs9tOi/RkzBqGy0n8Gc6ZJRAkaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358206;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=WRPdwV06c0XEQgSOM+ZUq4jzWMg7Va7M+mhJIFXmRro=;
	b=RSwKYvmrYoxHq3mneJKJbaLK5KY3iryIyHMEp/1faVu0zpi/llYPZyiWV1EPqUTopfjr
	 1wrwrqZCUKImsBodjZIVHWw6cOvzHk7WRUU1PFXhu5Q/5K3JPmGARY4Q80gDp4Bik616T
	 Kbn8gx3aW62nn7UeXeGriX/dhZ4mZCQYwJ4iaVdkFhuyile8AGyA/8NDips0xkfiB0Z7k
	 rQsSTxyIvdMduizg2z1hBmybxq/KHlqmMU/I0HsEwG/0Ubr1xdyOu+j6RkQl+dMZw/rPd
	 BlHoYOdQY/A4IddJ3p3fJzKLHoT7gsaC7qQ+OdY5SdYuzDcUDv7D6KDcJUWyUVWKDlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PVjmHmM7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDFA7606A31D;
	Tue, 15 Dec 2026 18:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PVjmHmM7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 629B41F01565;
	Tue, 15 Dec 2026 18:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797358206;
	bh=WRPdwV06c0XEQgSOM+ZUq4jzWMg7Va7M+mhJIFXmRro=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=PVjmHmM77V7L5GVLG7k4DwjlexlfEgFw9z/53Pb8UxTqbGMaXCy8ZN7yJGJBnQU4D
	 ictvbp9evpYpIRh1sdro9M6/0gsklYSbrcHoKfRgNX6AGCJEEye2n3haV4eNdlTldq
	 AP5hPwsiBeKPiSosyXJpbnwxwIGBEjSyBhck6MMIdqA9D+slSEGTNAF9B/LdwiBm5Y
	 r17pYi72/bcRudAo4y87p8jKHL7BfZC6pjNwukcYbJwnE1d1lXseLG0EwcRDu5/v/c
	 R43lU8PYUBR1LvHlzx0uUqo3ZhzsbtBCoAg2ZFYdQvSp8E7cSv72PWFE2a2/9qzKX9
	 rYV14RSvb2WxA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59B96392ED10;
	Tue, 15 Dec 2026 18:10:06 +0000 (UTC)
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
Subject: Re: [PATCH] Bluetooth: hci_sync: Check the command support of Read
 Sync Train Params
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179735820515.581697.11678729459105680224.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 18:10:05 +0000
References: <20261213-aries-hci-sync-v1-1-1f5db1ab4b48@yahoo.com>
In-Reply-To: <20261213-aries-hci-sync-v1-1-1f5db1ab4b48@yahoo.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: marcel@holtmann.org, luiz.dentz@gmail.com,
 linux-bluetooth@vger.kernel.org, phone-devel@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Sun, 13 Dec 2026 14:03:13 +0530 you wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> HCI_OP_READ_SYNC_TRAIN_PARAMS is sent whenever the controller reports
> the Synchronization Train LMP feature. Some controllers, such as the
> one of the MediaTek MT6983 connectivity subsystem, report the feature
> but not the command, and fail it: the initialization then fails and the
> controller can't be used.
> 
> [...]

Here is the summary with links:
  - Bluetooth: hci_sync: Check the command support of Read Sync Train Params
    https://git.kernel.org/bluetooth/bluetooth-next/c/8aed4b84fd8b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


