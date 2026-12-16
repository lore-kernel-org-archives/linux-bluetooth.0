Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433696;
	b=uS9+CC7VFxMuGhUQhBk06PWtR7DGQe53tvh2UitMd1Bz5BVGVo8nnsZO2vmVVtp55g2i
	 OR1CsEh/M9e0fVBJEX44VcHCySIK3dVHuIfDDeFhYmmrnufL4ERfg4EYozSzdIb22yJdM
	 p6BDeuEP4nzMbKFSLdt1xddno70alMR0MSrytHOecTHUPYBjcBs6/zO9gd9N0amfC9XHG
	 BiYSuABv8mUYHvOX8YKMqKOBxVeHDzf4Ck+iXJIhBuaerdrFiMLUrC8PBszNNg3S/sHAQ
	 OAW6/iUFG2WZ4nv/qt/grr3UwOnhyf7accN+iZbc3aCMUfgC8wEs8aXDCrZ5LIgum1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=aQaWEdgmzd/nDyt9m+DS+tRLlfeg/cKEhWfT5Uzgv1s=;
	b=2wMLSElr7DvAQaSUIlQh7+nH0KniDX/L/3MhuyokQz4i0cuRp6YCwO6IKIoFjdLMgyXn
	 KgYmaJ50ouMckFpJa0cvNhkRN8lgPVQcLqtAYxpmv1o9O2SJi8R5RzjBJF4cd8m4aZgof
	 jIyeRdtqjLBLNg9HcEe2VUik5W4vv+K5hiKTp995g14Ov3brTNkRFtAFrIJl/3pPe5fr0
	 hwzn0LRo21o0mGU18O8AM0R9HAPfpgS1WLQElzVejEq2yLITll5kX7Pgk+KbTvXbqeT5h
	 AUu38Jq3y5O456XeGvRMxFFvBHowDOBdH+sOFlnkC+SmcwqMmFYmhnKtk4jwSpZzuZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gy3lO+HS;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5CBA606A320
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:08:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5CBA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gy3lO+HS
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-86473d9d91eso1020521a34.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 07:08:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433695; x=1798038495; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aQaWEdgmzd/nDyt9m+DS+tRLlfeg/cKEhWfT5Uzgv1s=;
        b=gy3lO+HSt3i+tuYaSCKkmMLHkM/YUkjKdueAvH2O962MIqNlR5UqIHrVwjlljFhcVs
         mtGIXccWMWVMZhsuj4xtcJXscZ39Aa5BVqCSj3lSmaz0C9vURDbA5Td0SOhId3K8wH5N
         26TPPWzC67w2ssiTZO75tHsjPPem+ERlSqZW22sa09yCEP0ZmYwVCLb6gFfKU8Aaekig
         FhOIddHrWv1bqM4kSzxOemZdXfOuwqxr7snwl2fTaTws8pNAP4nwpuzbIggRog6A5gbi
         dZBDZVlc01cfeEX/HmgTtum4yMcanBcl//ZMRDG6aFiki6Z7BSKDoUNgeUbkwDHARWkD
         TMWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433695; x=1798038495;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aQaWEdgmzd/nDyt9m+DS+tRLlfeg/cKEhWfT5Uzgv1s=;
        b=wf/zOG28UbGH4CS1QeWt5Pltvq/G//Lns/3ECghNDDxmJJnLEBojEhSaa8dcPT2Dfq
         Pc3uRqO38vEFP2hXruv10t6TzYs0CXrAi184n6ywDsl9Z+UJB5v1Doqy0ivGin2lxvDB
         ImlgWqkgql/DVER+0lCMngFH88X+vbm/7DFKdY1RClSyq7FQQ9cgDDfgBfxal7E7frjh
         eX1lLhRTvM4W/z7Ep1iVL+uCcw0sfe/ZFL78fbgfVwoMzTyw1NDWQ6sa97MCm7ZR9Vi3
         YLz0ptgNsFTIej3MjoDQLE1nUTKQ8t50us08eL4Vh6mMP9jaF3RwUnCpwlcJkDjq1Nvu
         Cy4A==
X-Gm-Message-State: AB4q+uG8fCRCWNH3aws5qrglze1ytk4DiQ+tMNahdbh6C9kxMnAzwTCl
	59YM8vmbSa1S6kzoGNNUOrG0/kMLLZqyRyNeQDNjnaclh5pUqUc4bUMrPPZlMQ==
X-Gm-Gg: AZFdTZe+QyqsM5TiQmrBGfQ7FbetPj8xC0Pyb+082jh6asnvrxTCQFHZBWTLdKi7TTH
	1e0psurIBmyfRsTdPpV/gYTUJwxVaRf/X694/vBPvDUd8bieeNCF4y8z0f0uB6K2fiQ8+NFi3gw
	CwFzUS7r4jyGBMe+Pbh6YhQ/t+5gFYFhcayo2VFUQRt4OUXPsu/6JN5x+Fll3i9GJGpK2krHR4W
	h+N6hJBrghd4XKGLTrfZWIxFSMjYWF9gvSdEZVvzFgZXbIs8DTi9PvaAedPLgmFaSgkFsCgbJ4x
	HJtpiCHeh87RaLfgEnFXHyrJ0UEtqkWliHI9ubbfZ/bwYlRRy/FNHMhN9QuYpxPg6CqwRjl+/Ni
	neGUKBDyRQEyC288Jo+e3hKX9ZpjpPaf19qRvbE4md3XSbm2BcdGstT5IPlBwcopM9jthi+lUya
	gSFrM69FGImxnT+oQLNBT8j1qb5F1e1/Ga4BYMSKcRuibwbCwQ+dSj3M2i2c3WXYs9mhNC/1g2a
	/9ovqS2+hdLdYRG/BknVcG5X/nMWt7xNwEtBvO/GkLRkq6CTi3tQyOXzAWrE/Ndb2rh7AdjQP3T
	dQryrbJpro6xeOzQAOQ5nH7ayB206Uk=
X-Received: by 2002:a05:6830:270a:b0:864:4466:cd0b with SMTP id 46e09a7af769-8661cc896c6mr1833197a34.22.1797433694712;
        Wed, 16 Dec 2026 07:08:14 -0800 (PST)
Received: from [172.17.0.2] ([104.214.72.184])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d896esm5851582a34.1.2026.12.16.07.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:08:13 -0800 (PST)
Message-ID: <6b22a95d.494a2598.94f9d.96c4@mx.google.com>
Date: Wed, 16 Dec 2026 07:08:13 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6235008087884243185=="
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bluez.test.bot@gmail.com
To: linux-bluetooth@vger.kernel.org, weihong.guan@gmail.com
Subject: RE: Add the YourLand CodeBook
In-Reply-To: <20261216135757.2179563-2-weihong.guan@gmail.com>
References: <20261216135757.2179563-2-weihong.guan@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6235008087884243185==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: patch failed: arch/arm64/boot/dts/rockchip/Makefile:237
error: arch/arm64/boot/dts/rockchip/Makefile: patch does not apply
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============6235008087884243185==--
