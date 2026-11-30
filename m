Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068815;
	b=PUgBf6qASz4jiplPYhStcUd/htLyu5HSeiw5ZDPiWQdiH1Nl+V2HcwJcD8o8ccHUfULJ
	 FQLQ3ZUDiEu1xuGosrt7879LPsISz5pc7BEWp6fHVUprVhp4BPIAGEHh2sPM5d+zk0znh
	 DaoXb/CwTAVrCQY+1CE1OWI7AK5tLd5em9m4/I1wPdf8vWTpAtrvEfZ1BYrnte6kCNvtn
	 xSRSVx2QE297yoiC9/mwLiUcFxWuOof/YLejPtgDVpR6s22f/WOHfSPtmRrqIyNnvXKqT
	 31xNSO19eeN+0RRox4jKe/ZPnp041kT2SdegUMN05YfTZSTPYjixff4bujLvjyXabXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068815;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=7OwIOehwI8ukwR3mmlOkLLY3WWYgELLMBQRaGNs1E3o=;
	b=GBpnZ1hoMo2fdDu0qyUgjlQR5VzTi3pZ1l1EEm9C4lEIOWFCfcboOJF05w4ey+vAxl9n
	 1MrojZmll6z5+OuWZCIccFhYlllcw+roFsR2CuF0i35l9b9fYpsn9jIXj02GePYTUtNwn
	 F/tSi57QjjZCkdEe35QwrZiNQFAWmfrNS0QKZg9AVTFz3KGYt/Ecwhp528fi9XKR9oURF
	 K++V6YbUQVjchfhuN1iasSd+aMFanLRA0X49NWUaTHJgNffoiw5j53LK0TCslaAnxZMMJ
	 R4D4yZh1uC+zp0XdtFyEgPMaTZzL/7lm0aN0TW/5aTvR1f3hJNTbNi1SHLrsL3yI48w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8waGaCK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60879606A32F
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 20:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8waGaCK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 028D01F00A21;
	Mon, 30 Nov 2026 20:00:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796068815;
	bh=7OwIOehwI8ukwR3mmlOkLLY3WWYgELLMBQRaGNs1E3o=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=N8waGaCKo8jP8rsRO8v5M0RITC+BkKuIGAreQXOiphQ3mQe+nLTBmmDT28wEo0PMB
	 xAExtYLgiblEDeXP5W1ZQo7+0gpJEfyipldXYi9SqOin/bSH48ajLG5XeIwvT4YPEK
	 ExatqijjkAVgIiTOmIBpYo/lDOr+Tf+I9nnj1WqT4W+p8GbkDSnRDwc1T9vzgMR2ke
	 wV2c8ZYx+aXZPKqIveFmJyLsUIl++PB/5buDDw8iew0ax3KAckjSJ1sOyAh9MsPjm8
	 HNnZu1pm7nlwwS4nLnViov4DNA3OEALdKxsgrixPab0wDIlyza8S2aGUzKSfd9Mq+c
	 13bXQgn7/hEfw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB8FD39E8A71;
	Mon, 30 Nov 2026 20:00:14 +0000 (UTC)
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
Subject: Re: [PATCH] Bluetooth: L2CAP: Don't lower the MPS of a credit based
 channel
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179606881349.3991376.15319663032893898937.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 20:00:13 +0000
References: <20261127121317.2377676-1-simon.mikuda@streamunlimited.com>
In-Reply-To: <20261127121317.2377676-1-simon.mikuda@streamunlimited.com>
To: Simon Mikuda <simon.mikuda@streamunlimited.com>
Cc: linux-bluetooth@vger.kernel.org, marcel@holtmann.org, luiz.dentz@gmail.com

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Fri, 27 Nov 2026 13:13:17 +0100 you wrote:
> When the first K-frame of a segmented SDU is shorter than the MPS,
> l2cap_ecred_data_rcv() lowers chan->mps to its size, to hand out
> credits for smaller K-frames. The lowered MPS is then also the limit
> for the K-frames that follow, so a peer that sends a short first
> K-frame and a longer second one, both within the MPS we announced,
> gets its channel disconnected:
> 
> [...]

Here is the summary with links:
  - Bluetooth: L2CAP: Don't lower the MPS of a credit based channel
    https://git.kernel.org/bluetooth/bluetooth-next/c/a50bdbf6fcab

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


