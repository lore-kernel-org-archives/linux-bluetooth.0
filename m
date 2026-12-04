Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398809;
	b=H7HHpp8FMxMrzhyB06D09Ff85plzzBMz2DfcVRprUyjFwTlS53sfMelbTme4cKlrwm39
	 R6ZAuLjrzmQQS6+lm4MBIYx/qrKdnRrHS8FY/HcKnYBvpvemvcGyjrH8KBiabq5eIoAsx
	 KCAvr2sFKd+8umkIY8tre3XA9p3rO1bE5dL2XjxLc7rrMG6GRNVsS4A7wdqhreXQe+pWX
	 xJLWHlsfxDxiEvSjzC5j9+YYye24xsA15obRnILYeG9uKDFcS2mKWVSHmsPYnQ595TrZo
	 dE01sV0qhC5ldjcunflctaZh8KMEeUHGQaCH0HGI4KH7WSSO4z0qIwDboivra7jJSYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398809;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=La+HRDftbbdmJgTavxMdod/9ZGzE6rmbJm+6QHD9EeM=;
	b=IVo8XqF02Y1Z83FMKR0O2IypgCcRcFUOFn2MvALtlgK0TKTAKAv7EU2wdy+KD2bqI/l6
	 EQyzC4pvhXWWJZSwUGZcqvBUEvXvSrDBo4RFfobqvq4UYSUiyKWOQzUbNYj/hgQ3KxVBF
	 bizP++a1YTQ9XQaH4+3YaoMERUmWNqnSA1LF755GnwNQ/B1qAsfk1YxFuMGqAzGXYb7Et
	 rRGw2Rj7diFpwmZK4QzvmarESEV7K8hglUudkWuO04BqB1vR44MTDGmbpt3r6GGHzT2Pc
	 xm/VR0G8Xl1jt947M8RhoZ45JhA2lfepsFw1WA5IVbQ0EhkT+qTv/iTyuvCqP4UQ3Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJ3uDjcJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DAC5606A32C
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 15:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJ3uDjcJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26BCC1F000CE;
	Fri,  4 Dec 2026 15:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398809;
	bh=La+HRDftbbdmJgTavxMdod/9ZGzE6rmbJm+6QHD9EeM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=BJ3uDjcJ28MmGS2tA+G0Vl5csFd2hurCVv0JMgejgi3PV77QsEF64g2+Vlfuc5suh
	 CWrLQqnyhxz+3s7IympJk+9f0zDtsjL2JlroGcX6UtbUn8CDk4W7LLkntRssvY33ot
	 RXoIgs0OzCP06+suTaEXj/WTyzDQdu8kdxWCfosfsYy+YuaQaa+VHKyTFBtl8GvWhc
	 I3SGtzu035nWwqmBj5Ad2B+V1SiP4df1ZRMpQ7XpY9NFrHVFNQxDh8EAvKcmoVQs6o
	 WocfIjIGWCVygwuKRyDCwV6zQrFi9ERKyLbcmJf5+IuIo1A48tjo+947as5NRphtKC
	 juYX9MFhmiezQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C8893808236;
	Fri,  4 Dec 2026 15:40:09 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ v1] mgmt-tester: Add test for Device Connected with
 missing remote features
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179639880764.1232901.16809298596907304525.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 15:40:07 +0000
References: <20261203205525.950813-1-luiz.dentz@gmail.com>
In-Reply-To: <20261203205525.950813-1-luiz.dentz@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Thu,  3 Dec 2026 15:55:25 -0500 you wrote:
> From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
> 
> Add "Pairing Acceptor - SSP Device Connected" which has the remote
> initiate the connection and pairing while dropping the Read Remote
> Supported Features Complete event, so encryption completes first, and
> checks that MGMT_EV_DEVICE_CONNECTED is still emitted.
> 
> [...]

Here is the summary with links:
  - [BlueZ,v1] mgmt-tester: Add test for Device Connected with missing remote features
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=47eb864f06ca

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


