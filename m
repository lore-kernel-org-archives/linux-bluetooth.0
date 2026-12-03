Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796329807;
	b=GtpgFmhloXivs+IBM8vmoG+d9Bf6xmOUIfRmwUoEETaEVlT92IpmGMg8E3qIjEvhWfQs
	 g8WbjVT5zJeLkCWreeJR5eUUY8zzbFv9xKIfDEFQwGy9lYrfkifRtcj5P6ukXTNSrZSTN
	 kGhvBm1jlSWxPoLui8/HrTQzZualbXljLF0qIUhwTw2XlMzUMPgSArCdYmt9c2K2mxQ6f
	 0Dlm/0DSq80xhqwltoNuSS5yG982X/gMozw17ewwx6FnnBdMZ/1Mt4d8/RID+KaA2bWne
	 rRfvxWXs+J6B+nFrXTWEsahyKMND0ULRsTzx6iIY6nFqNu4QB+2bJmBgEBVC1xDWqPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329807;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=egRGC3dDn1RXcQ4ybW7yRy/jaDgDTWWBEGoqN4pyqIo=;
	b=kthbGAOem6Fwu5bu88IZSS/rFmuG5YOcJ8dDXEZRV0n3Jf7t60eoxMw3zIIOpwgwG3/q
	 XiWwwqvWQGDEC4qtHt2gdrL041UTfl0FZmWZ25TONgyFSdxeBiKivuMpmQeL44UYPW6Hl
	 oVRehnpzcLrNdlzsQ2tiPb/64bPx0GpK5D74uwzjisFySIAWN6bTMQ1AT+idfWgWP5npQ
	 8YxM1hx/SsQ0bzfQDNWi00yI6d071r8sI0DkYVhmigspAtDKMOU6WxPF0PRSn+rwuKrSr
	 OeJrIz/fWvCB1iY/B2uV3tteFzCbmsVDnLwNt9vUQLkpLJwR+pyXn3s1fzOSTMGg+2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXlUEdBr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4154E606A322
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 20:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXlUEdBr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCF1E1F000C2;
	Thu,  3 Dec 2026 20:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796329806;
	bh=egRGC3dDn1RXcQ4ybW7yRy/jaDgDTWWBEGoqN4pyqIo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=kXlUEdBr1oZbg6PXJfEdjTPZB7gMrdRnTXttzpwKJZhXKSTn+lRshtgs2FUu+ps4i
	 eA1Wlq7yyC+kFDKZhdnVlbYYZSzgkNnihXzjYChUxs6dei7THDP1Yf7EzXG56klj+x
	 ycVBOvlMxIyPXTYC+kZLtqofv1nbSC16vc/9J595gOc1ktOTw37gzrg5Cgldr/UiNU
	 T/YrXe8771WsGg/C9QUqhYSU+i+qE106W4CeFccJ/BzhUnAjyh9tSojdm+OrihOPTi
	 LIsB/3CRx2ECXYTBmUI38tLgTNNBxNKIXi5OAzofI6ntpVRbHLHDuTdrStnnFrHLTP
	 0gkBfhls3arDg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BAC3823014;
	Thu,  3 Dec 2026 20:30:06 +0000 (UTC)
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
Subject: Re: [PATCH v3 0/6] Accept HoG Report Map longer than 512 octets
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179632980565.648684.11377610717097237357.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 20:30:05 +0000
References: <20261203153408.31769-1-seb.witt@googlemail.com>
In-Reply-To: <20261203153408.31769-1-seb.witt@googlemail.com>
To: Sebastian Witt <seb.witt@googlemail.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Thu,  3 Dec 2026 16:34:02 +0100 you wrote:
> Since 5.88, HID over GATT devices with a Report Map longer than 512
> octets no longer work: the Report Map is truncated, the kernel fails to
> parse it and no input device is created. Several keyboards and
> touchpads are affected, see https://github.com/bluez/bluez/issues/2814.
> Mine, an Inateck KB05113, sends 637 octets.
> 
> As discussed, accepting them is now controlled by a LongReportMap
> option in a new [Input] section of main.conf, enabled by default and
> disabled when Testing is, so the limit is enforced for qualification.
> shared/hog itself keeps reading at most 512 octets unless told
> otherwise with bt_hog_set_long_report_map.
> 
> [...]

Here is the summary with links:
  - [v3,1/6] shared/gatt-client: Add bt_gatt_client_read_long_value_max_len
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=0dcff0e5348b
  - [v3,2/6] main.conf: Add LongReportMap option to [Input]
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=137a141a5732
  - [v3,3/6] shared/hog: Add bt_hog_set_long_report_map
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=3fd5e2572990
  - [v3,4/6] input/hog: Accept Report Map longer than 512 octets
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=66df3faaa886
  - [v3,5/6] unit/test-gatt: Add tests for long reads beyond 512 octets
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=8a415b470b59
  - [v3,6/6] unit/test-hog: Add tests for long Report Map
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=c95d5627bd2b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


