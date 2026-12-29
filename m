Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572012;
	b=hw8FbYZPXsIAmm54znUXTJLpQilHWvx5zScjKSMfk4LfNX2ofcbf4IKGfJzSlOZ1FRI3
	 M/fP7m0x1tn8mtKanmQUDG2ybvP5LNftuj0bNxVcoe94n/b8oAZKZHgCQtJHRxZ282zEo
	 c+7jHHQg+x2IceDNwHPIz8Bb2QGn+F76GgXG7bqObGEA1DHGx0PMa9L4Fe/ADlEFEQSnp
	 XHm1ooYfMhkbIlKRQN7jr42jVtIRnEapDcKFK9libVTQyGB52TrPacpSXm6EPstTDYd8b
	 PMq4xXXSpKIfRW/Y9l9iJtvh5URpKl95gML8gOZx81nfOSx6ceedWODqZXeZpwoZc1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572012;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=HBP5b0R/ilM41DYu2rd/TTvlu9Q1SX2t1phsZqbdRJU=;
	b=IFUX8jfxqxsX2DwVUGNblHMWSZTYQrMHG9ZxhC+k1N2BGZH0R7NFtwOIKWEaUcYKxc/2
	 W/zgYaijPfSgYiMRduq34YOi4EZvpQ2UmuPGlsOJW8CGd9GM12jz1rpSxY3Am95UWCPs0
	 OHQM6mcpgUPHpIEIyma9A4zYIrCLAdOkat4EIpoEopv7cZAUl/nSpAVClj+YGNyIMBf6y
	 F3EtlJOmpLEluG2kM3PzgS9u9Cn6pnNFNH++BX3KHG5ipRF5OU/8osEq3PyJyZgRkTW0v
	 J8L5fTck8oaepOFBicOxJgqdQ71C62fX/37HB2V4/S0KM4wB0Q48znBbsZ9sg0uRpqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bo3dSVE+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 618F9606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 19:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bo3dSVE+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08DAB1F000D9;
	Tue, 29 Dec 2026 19:20:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798572012;
	bh=HBP5b0R/ilM41DYu2rd/TTvlu9Q1SX2t1phsZqbdRJU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=bo3dSVE+wb+9L72dIa/fFJ0gE3bQd/0SvylIBRpQlOq2JWvrZCtNIg2ijxdV52wPN
	 8y8XlKSrt/POImDvs6MDmTPuh6rvM0vLt8MolJfzWrcl47sfUXj/Q9Ivvux/bnHpoA
	 iKhOeXnmFlPWLS0KkyH1kpneDh0KQuf4LFa8MCM2XyA8scudIdmSrFwUdAou/63CHu
	 Ks7XR6XrR3OUktSuMAQqj0HmDEArJyDKLg0goA5Ff50iZ7QjjW45dwJvh8j4KVEDUY
	 aB2LvPWQSXSeXnzdUU4iUQwRgFOf5c9q9DGTA2EyzGCsWhABUnZpOTi3of4fKQcSAz
	 M/qGWrHGa3IAw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3D81380820F;
	Tue, 29 Dec 2026 19:20:11 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ 1/2] gobex: Fix crash on EOF in read_packet
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179857201065.3016627.1830513574992399465.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 19:20:10 +0000
References: <DNWYAO9YDNIK.3PKW1CWNS799S@postbox.yandexcloud.net>
In-Reply-To: <DNWYAO9YDNIK.3PKW1CWNS799S@postbox.yandexcloud.net>
To: Aleksandr Makunin <aleksandr@makunin.com>
Cc: linux-bluetooth@vger.kernel.org, al3xandermakunin@icloud.com

Hello:

This series was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Tue, 29 Dec 2026 05:01:06 +0000 you wrote:
> g_io_channel_read_chars() only sets the error for G_IO_STATUS_ERROR, but
> read_packet() dereferences it for any status other than
> G_IO_STATUS_NORMAL, so obexd crashes if the transport reports EOF
> without G_IO_HUP. The crash was seen right after the DISCONNECT response
> from an iPhone:
> 
>   read_packet (err=0x7ffd77380398) at gobex/gobex.c:1312
>       read_err = 0x0
>       rbytes = 0
>   incoming_data () at gobex/gobex.c:1364
> 
> [...]

Here is the summary with links:
  - [BlueZ,1/2] gobex: Fix crash on EOF in read_packet
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=85ff2fea3b6f
  - [BlueZ,2/2] unit/test-gobex: Add packet transport EOF test
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=1449ac842379

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


