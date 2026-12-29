Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572016;
	b=N2+YlSQ/OF3zbzZ0w58IMv2jtpSZQhWkTWS5MlTgZOx7cQbmZHMQt+dp7JicOdAgNtfn
	 HzBJ4ipfH39wa9PuKoYM9ChqYs7St3Ujey5uGk03l37PAbQhnjCYaHAogRen4GP4uOn6S
	 pzQvcXKdbZS3f4ZUCrsIV75/7IlzcDs5hNZEd+0UL+i5dnqV8vl4Xqg73ZKCanP5WeaqI
	 l4dtrP4MjSbY8vy6+cMVwZ6MWfBJ/yfAlx8geQ6h9aA4l/KOAXvJxW6SDHX0II0zo9L6c
	 BhegqkpD55oykpFY5mpcKKWyqPx9WPjRtQNg4raidXCfbRQW1fMI7I74PwV7/YRq7Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572016;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=VL58R8UlxjUdooBiwvRHRYcjL3nM6RsJb5GKozLgqPw=;
	b=U8zeaep8ssapfPbT22pWfnv7xHov7uDhqV+QtX5e4fNEqfZZhQx5WdjKrs5sFgugxeaU
	 PeSBRf/FxWWFoiUJTZrnqkEc98IIhpT2LaAVi3Mb/L+j16duH/fdvcu+cuI/9la/iW0xJ
	 qubyHXvb+83Z+6GdXx3bYVVZBTTqz/VCrwj3zlOaSHn+WWjVNvQPYKLE3WfKfvHuI+55H
	 4JH2pfLLS8CZmMBRNugkdqJ3Eq/ErktJ0FSr8V+tfsCHAhgvVbBqtqkmEa/Sr28pYUGVC
	 VSGQQLN5RXKmpkxO1DU6uv6AJFisWlXEIHYDSTZubIusYE3V0bOCo32UdFc+eY6cYfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWCyh90L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A55E4606A335
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 19:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWCyh90L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82A9D1F000D9;
	Tue, 29 Dec 2026 19:20:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798572016;
	bh=VL58R8UlxjUdooBiwvRHRYcjL3nM6RsJb5GKozLgqPw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=IWCyh90L228/5gdAFJWVWlarP5ZTxE96mIWern9Xy98P/vBW4Dq8UiiGGBytYxzqe
	 nCJ2ZkZdZS1YxcIBJYbXn86jSrgRg2CcNQnJkxGCguXlcqxvl84weC+4ZtZxeze40x
	 J4LkjmwTfNWau8OYRY4pj/JaXjSL/8kAfVQPSVQLCtL9ZjDPZm/XOvYJKN/Uk732Mh
	 X62zop3EySxVSW0IrnfpFM8dkXkZX63PydPK16AIPU8MrRMPuPem6WtMlwMztp22we
	 nTWbUdKgdzEvedpsEeZfQvmDPolkDMA2Fz4EwWEBqOy/LWkZ1TunkhzoLTEj/pB2OA
	 wzKfT3EednQHA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79BAA380820F;
	Tue, 29 Dec 2026 19:20:16 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ] gatt-database: Restore app CCCs on reconnect
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179857201503.3016627.12991938233149727328.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 19:20:15 +0000
References: <672c588b-b106-4b9f-894f-a245240da660@tawheed.cc>
In-Reply-To: <672c588b-b106-4b9f-894f-a245240da660@tawheed.cc>
To: Tawheed Makhdoomi <_@tawheed.cc>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Mon, 7 Dec 2026 20:03:45 -0500 you wrote:
> The CCC state of a bonded device is kept across connections, but the
> notification IO an application hands over with AcquireNotify is tied
> to the ATT bearer and closed on disconnect. A bonded client does not
> have to write its CCCs again (Core spec, Vol 3, Part G, 3.3.3.3), and
> writing an unchanged value does not reach ccc_write_cb(), so the
> application is never asked for a new IO and its notifications to that
> client stop. macOS behaves like this when it reconnects to a HID over
> GATT peripheral implemented with GattManager1: input reports stop
> until the pairing is removed.
> 
> [...]

Here is the summary with links:
  - [BlueZ] gatt-database: Restore app CCCs on reconnect
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=7344cbdba515

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


