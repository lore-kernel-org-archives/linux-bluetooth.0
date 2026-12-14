Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270011;
	b=2Y2+7hs9dKy4ipSiUa2/Cw+nJ5yDWGFIDI7mHFTzegTpwEnW0jUAlN7xFmKHSo0brrfv
	 0pcJ0RhyW2ZiMwl12KiPi6OWrABF4wekz8CYnVkfZ3fojigDehkSZ8Xlr7wvflK0F2Sq2
	 MmXYiTez2yaxTLMgG8X0LV8fgylgAKQ24MAur0FoeAUSiaTGqd2kMS+fjUuR1w0pxWNfx
	 nRpZgSop2Ir1ZnkiZo6svJLwXRBnnp5U2l5V9d5LahspjcHdX3gzrbnuZitUb4jF6x4HW
	 iT9AHW5oBkTcfUkMDAH0wF4NxGD7QW4YZDmpqs+T6uJJvgVptFg/NBiQuHpJhQ3UHag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270011;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=AxpEPmVvRk2v2v302SvwCWjUtS1yxnNy0tdOnEyinbE=;
	b=Tv/GBgIKJFGCeQ1SjrdceDJ4nVcoYf49niJjR/t2tJiJGYCUGMQu6lFBl0q/81gIykEf
	 rX6ZjRhqRMcNnYFN9/MfeikEPBTUd3ztxrbmK8pah93vbSSaEe4AGlbUQTyCxHH7YyD4J
	 OzBK0Y00uYd0hAINbe4Yw4zNea62D7aLZaZ6jGoSU8iLZxQrtXyG+9YBKYGmvRrwhuKHi
	 s/J2OinN1wOxYtSoa4MlZG1Vh54h5RAznhqn6AblWA/zva3bvZdClzcX6RExg81eM6FKC
	 L1VR2E4kd68sYmSTvmBf4qP2NzzhtSYw2XiMIE+/6OUPz/I2EZoi83GsjOcJjLMDQGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bWjR6JYg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F4E606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bWjR6JYg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A46A1F01564;
	Mon, 14 Dec 2026 17:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797270011;
	bh=AxpEPmVvRk2v2v302SvwCWjUtS1yxnNy0tdOnEyinbE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=bWjR6JYgKcPk+MjHDDuSCmDATyYsL1+SVd6fvnhKVd43oqbL7yW64EmbA22Uoj1cB
	 r6ibKKpU8X+hPZadYCBcN7l8zFypoSnxlgFDZWpgEP+fG07WEcu3MHd6DfIH+pjLGv
	 3GKdsAfoGAT4cAMc3yIwmI+OJ/aIqiT2h2kCTtCG+YtmyAjlgEEj0rpf8EaMS3oi15
	 zUN3otG4YQe/pb9UDUXQbc+itTn0ryB+l6hqN8fmQ28lTdT7bR6039m3oEsXXeuJZ4
	 OnKKJElMzJWXX61bcyy3JBMvKYno7Ubjc4Vp/RFKYOqM51iT4i098Xoq3stVB/5jdC
	 6UIi5UyPj5/vw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 5E8C838068C5;
	Mon, 14 Dec 2026 17:40:11 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ] emulator: Fix RFCOMM data length encoding
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179727001014.3080375.6184934863953281331.git-patchwork-notify@kernel.org>
Date: Mon, 14 Dec 2026 17:40:10 +0000
References: 
 <FRWP193MB27602CF34F84E1E3AAFADCFCA2522@FRWP193MB2760.EURP193.PROD.OUTLOOK.COM>
In-Reply-To: 
 <FRWP193MB27602CF34F84E1E3AAFADCFCA2522@FRWP193MB2760.EURP193.PROD.OUTLOOK.COM>
To: William Burton <will.burton.linux@outlook.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Sat, 12 Dec 2026 11:23:04 +0000 you wrote:
> bthost_send_rfcomm_data() includes the frame header in the advertised
> information length but copies only the requested payload bytes. The
> two-octet form also leaves its high length octet unset. Kernels that
> validate RFCOMM frame lengths therefore drop the emulator's data frames,
> and both rfcomm-tester read-success cases time out.
> 
> Encode the payload length alone and write both octets of the long form.
> Reject payloads above the length field's 15-bit limit with a debug
> message. Against the same kernel, the stock tester passes 11/13 cases
> while the corrected tester passes 13/13.
> 
> [...]

Here is the summary with links:
  - [BlueZ] emulator: Fix RFCOMM data length encoding
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=b25db6c850f3

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


