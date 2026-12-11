Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007211;
	b=1222grAmTYaPDNIeAASlOA68WZeG/aGQNEoYd5wQOZ2X7ieFFeoGtL1BI2T5n3xYVvaY
	 SNGSk2kah1HHQ9GLvywQUQjVjSDJAF5XoXopU4wY7UItTyaB49TOjfNv78hUoc0iWs3jK
	 7GtSrxA11PeVbtcpOcUchndhrRKFwIfkdTt2okxC7/IYfhVrKsPxER5gRw+yZQ7RBGBCH
	 xN4+wxtQJJbNnKJ4RROfOikdlvKhjm+zNUUriwglwDmuUmGZgzJhSHnw+CWNNMdTTxfkT
	 0sOFja1QPzZJZLrTIpIlxFignVHgCC7JUMh7F3855El1VOVe+oK/z551qfcH38/WPcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007211;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=BZddM4I8ctFkWLWp8TRynvyEZa0KkTdNAyLTToaIPCo=;
	b=JmpwqfUQrLSAFeOKNbwzTrXuCn7VbUu5Kg//ZxNW3AM+Eh+MiezuzODDVAF2rToTBAwY
	 9hCP+vzo0i//0vWawSpPC2Ia/iPeAhgsNfDRC7fNL6tlJb4DcVSOGlTXpnU4IMRZj77fv
	 I4PKE1CQeINRztytd9gdfkAnLFbAgTrKAGrkNQn6QxOJk/ZYaT7KbLBBbuOZrASJtxxy4
	 C99ZHFLtTMBKi7BfLkylqzUWJoIDn4r/f0y7vf2sA7hzP9Oh4gs8xwu93aSJyyNe50pEd
	 awYlsIsqlalqaP1GvdTdlCTY6/4QImwapDES2ZvCPyrOIcblQKdKm6XXWxWQ07DcXdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lN2nGHyC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7F00606A6A8
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lN2nGHyC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6586A1F01564;
	Fri, 11 Dec 2026 16:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007211;
	bh=BZddM4I8ctFkWLWp8TRynvyEZa0KkTdNAyLTToaIPCo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=lN2nGHyCEmTbhAwXffnCS0Qgg+NsdmpRaI3EMmfQLQNFOc1L57ywV/2F5jmcFx2SW
	 isakenbM4EaT9Sdo/k6ONHSuobCAVVnT/5mqoTJum55dJI3a959mcy1uh+/nyhnBOF
	 3g4Hw7gsfZYSLx9ZGlYLW9hAMmj+oWaajPobVPmuCGBmK7v86WkuhIfqdeP9vnH+qr
	 ARUACu+WLXIJRk0MBANleDtA9KqWkkcBI+nAEEnB9z+pEuxPeWs7cBfqk+w07k47Lh
	 1mGYuF2bsgsGaJBXBv1pmQSof/BeZHXl1DafQ2+5FsSBeksDfUFZ0xyKFvsyiSjjj3
	 SKsWQPJvrgkFQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59A23391B055;
	Fri, 11 Dec 2026 16:40:11 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ RESEND v3 1/2] shared/att: Confirm indications
 without a
 registered handler
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179700720989.797133.11073365969139560148.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 16:40:09 +0000
References: <20261210113702.690719-1-simon.mikuda@streamunlimited.com>
In-Reply-To: <20261210113702.690719-1-simon.mikuda@streamunlimited.com>
To: Simon Mikuda <simon.mikuda@streamunlimited.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Thu, 10 Dec 2026 12:37:01 +0100 you wrote:
> When no GATT client is attached to the bearer nothing registers for
> Handle Value Indication, so handle_notify() answers it with an Error
> Response. That is not a valid reply to an indication (Core Vol 3,
> Part F, 3.4.7.2 allows only a Handle Value Confirmation): the peer
> keeps waiting for the confirmation and drops the link when its 30
> second ATT transaction timeout expires.
> 
> [...]

Here is the summary with links:
  - [BlueZ,RESEND,v3,1/2] shared/att: Confirm indications without a registered handler
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=4427c15e7f80
  - [BlueZ,RESEND,v3,2/2] unit/test-gatt: Add test for indication without a handler
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=a083e526ece5

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


