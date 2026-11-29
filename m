Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978835;
	b=Yvo0d7trcciBeJwtN+4kqf7aD6iAT6kjoVsggw4pzduJMJVLHkC792ib/g76gn71kjq9
	 2SIsUp3OqCL3Ul4gHP0Fjo4dwuIv7jwUDNJjEiMIfcC2XHJcZQiWfhJJGK90ULcH5DC93
	 eCARIthFI7yNAPeQIJqtseAGE9KIMEfpTV7qwLDWA77nSCe8MFrgXwGFxpVxjuGuoWxmG
	 arXzW0FC1Artf/im55oEcbmOOU5MfiPoOz+ozrd283vqIfAj20aiiXIcBN0t1Ww+XbR0g
	 Mpnc6zkZLf7RMK2pHd70uWovLNHufqKZc8azfnV/bgprltOyiDOmsJubh4r6dA2hc4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978835;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=E5/GS1XNCPEwQQgk1Wdd8QlMTiywRXVpRRc9WjrdoGs=;
	b=nGb+c5Bu1twhIEfDYftD4zXER8+9vbskO2RdDzYY4//b38OBHlpAEfFgJbQXFax5GklE
	 l1YBatOzvbVmljRh7EZiF4U/7CwtFSidVMcvJox7oG6Q2SYWOz1Retbg2z7lgWJn7EAwX
	 tJW8crk0urL34NciQewBo9DNFQVZVUuYZVlftRtEJvoaGquAk/ltcNfUHABKQ4szd7I0f
	 5xCx772kSoqT2FYpqbyLB4zWcqII0ySZ3viW5M83LBnmTVj76Vze55gBjT0cslKbIOVTB
	 6a74wi4VQltcvXzqPcSsAzoS7JtnpLfqnie1YV0nAIahs7UMfwBOxo9++jmV97vRHJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l4Nw9Roh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE96C606A323;
	Sun, 29 Nov 2026 19:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l4Nw9Roh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 391E21F00898;
	Sun, 29 Nov 2026 19:00:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978835;
	bh=E5/GS1XNCPEwQQgk1Wdd8QlMTiywRXVpRRc9WjrdoGs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l4Nw9RohRf+Wa5vH97ACfwW6qe7FuFmQ6bgWl1pzbs3+4i5mfMkZxRQE+JMw7X1Mo
	 3jkEWFwWDH34CRVk94koMH0Wi/vqhUEhR+tsfZ8CZs/VN0OlXXZVP9ytuXNRS2EggW
	 C425VEHt81pIuIbHT4zB7KYQU98/ulsQlydAK0RWwWjKdk5HwwLQd91NWgQP+OGhPn
	 fLyRdubeqb1zBI6mKQyCoZ9NpHzNWb+GGZOWtuGrJpTgUU1fjs5O/N1Y77ePHIujTh
	 X75l8CJ/wl8czFjyD/RuE9A6mcET9v9VLADpajA+lWyg75DG6TBJ3S5atdoJTsLBVd
	 yNgYnQmZHcGnQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	luiz.von.dentz@intel.com,
	eadavis@qq.com,
	marcel@holtmann.org,
	linux-bluetooth@vger.kernel.org,
	syzbot+10bd8fe6741eedd2be2e@syzkaller.appspotmail.com,
	Dan Carpenter <dan.carpenter@linaro.org>,
	Dominique Martinet <dominique.martinet@atmark-techno.com>,
	Salvatore Bonaccorso <carnil@debian.org>,
	regressions@lists.linux.dev
Subject: Re: [PATCH 6.1] Bluetooth: L2CAP: Fix corrupted list in hci_chan_del
Date: Sun, 29 Nov 2026 13:59:51 -0500
Message-ID: <2026-11-28-1-daily-reply-0024@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127080307.3214776-1-dominique.martinet@atmark-techno.com>
References: <20261127080307.3214776-1-dominique.martinet@atmark-techno.com>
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

> This fixes the following trace by reworking the locking of l2cap_conn
> so instead of only locking when changing the chan_l list this promotes
> chan_lock to a general lock of l2cap_conn so whenever it is being held
> it would prevents the likes of l2cap_conn_del to run:

Thanks, but this is superseded by the copy already queued for 6.1:
ab4eedb790ca ("Bluetooth: L2CAP: Fix corrupted list in hci_chan_del")
together with its follow-ups 752a6c9596dd ("Bluetooth: L2CAP: Fix
use-after-free in l2cap_unregister_user") and 115e6a21c88a ("Bluetooth:
L2CAP: hold l2cap_conn::lock in l2cap_connect_cfm()"). It will be in
the next 6.1 release.

-- 
Thanks,
Sasha
