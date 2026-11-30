Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068817;
	b=iHk5H4ly+e6lUVKFSpxh5D4aPnF/AulAjqekbwS+S5deJg9NGZTu2pTvWKYXvXxQWPrP
	 4bQ7sViOP31+5nSAyWGx1eV9nkmMkL7yRvL4cOETG6Mfkae5AAQ6aBDuqeJKodntc1LBU
	 UhBQO+v2eZipLnNmnP23vvAAppQwMt01d3fzL8geX1pjY4VnQ5KiAK0a8sEjXztvAWW61
	 HygxC8WJ+Nmop4vEAONjefiv1rGLIxSVe3tKOLQUkMbKLIcbg0vx8ja3q7A5oszusbr3I
	 nphZ17X7y3uRBsv3240/vSK9MuCZ+xiwvoc8hDgEhyfl/ZTYeJyBxoV9yYSxfJLaRAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068817;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=fFuIjnnNJwEWFiMrpc+q5kIZrSPg4YDJqr7YGeFB+dg=;
	b=A6Nlo7Ue0BE7iyfyrx/kfvonf961+yxRPbn78biSGG/u4NaqLvEWvenu7uUPTvpQuwTA
	 B/TBJTMqBAb4XfxJ40u8IkAupWMarXlRUBtBicgpwOZaHbsopLy2nKG1v6qTN53Sq680b
	 hG+vrD7p+aQLJ9DVh3SRo9XruMQtH63DwWKOnU6loTj9fZdh9ht9R6qSd2wIj5opxRO6S
	 Ck58Dtyp1LJYg5wOCUgOB+uGX5p02qfQLkJE9SqMhknoyVVzzKxpi3tw4jrIc7IOHuiJt
	 DUGJHrh65ozPnyAhFQZXOoZV/s35h1jCAtvM4Hi0oNB+jwRYxe6gukxN7Co4k/WoPQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQToNDEN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF3BA606A6A6
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 20:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQToNDEN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F5B31F00A1F;
	Mon, 30 Nov 2026 20:00:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796068816;
	bh=fFuIjnnNJwEWFiMrpc+q5kIZrSPg4YDJqr7YGeFB+dg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=mQToNDENIWzQluy6VslrT5ipjHavHVR2gFGeVjkmgPavLXA7LnOgY+/mJPTEAfGth
	 eIskTGyE+/SMTOIEgbOWS7X3w9TXsPh3ISHSdtozVsZUkxAyKMk7jNL/+51EeIouM9
	 12cNtJtWI0YdR2ruq4fMfIyLP391YOjFImZOyVIUm4dwhPh2hbgsOKnkWAw8r/Ke2h
	 kD8MPevr/tJEKs8LHNH+TUIdC8GO7pz0RA/9w9wKrexGsW80JCXO85exTOoLPAovf/
	 d7KcisSbfCAQdkea1/ZAHLZmb02T9xaLdiI491bCkMt3lTC1LI1Jspakhkk4u6xDkX
	 dthAGyQaalTGQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 717CA39E8A71;
	Mon, 30 Nov 2026 20:00:16 +0000 (UTC)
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
Subject: Re: [PATCH] Bluetooth: btmrvl_sdio: Bound fw dump count by memory
 table
 size
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179606881499.3991376.8331723329467468105.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 20:00:14 +0000
References: <20261125121304.1602985-1-maoyixie.tju@gmail.com>
In-Reply-To: <20261125121304.1602985-1-maoyixie.tju@gmail.com>
To: Maoyi Xie <maoyixie.tju@gmail.com>
Cc: marcel@holtmann.org, luiz.dentz@gmail.com, linux-bluetooth@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Wed, 25 Nov 2026 20:13:04 +0800 you wrote:
> btmrvl_sdio_coredump() runs when root writes the coredump attribute. It
> reads the number of memory regions, dump_num, from a card register. Two
> loops then walk mem_type_mapping_tbl[] up to dump_num, but the table has
> 15 entries.
> 
> If the card reports more than 15, the first loop can store a vzalloc()
> pointer and a size past the table. The second loop copies from the
> pointer it finds there, then frees it.
> 
> [...]

Here is the summary with links:
  - Bluetooth: btmrvl_sdio: Bound fw dump count by memory table size
    https://git.kernel.org/bluetooth/bluetooth-next/c/5412aa9cff3a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


