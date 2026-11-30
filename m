Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796013428;
	b=Ixo3Kcikm1zZIhOQDOj43Ii7tbn7FKOBLqe1tR+aT1qd4Iu3vtfiu8GtoxCEYiNxbqVd
	 Sy0uny88r+AeMAdFgWmYFyRrXKXKRheLOHTYbuVzEHRPOwTLvHiR4OesquxwA2Oq4m/2g
	 0fuF9pofj5db5IjwBiG1WYgW+MhHhhTf0I3twyVij32X66jOsdofkvRKL4UxYq6K+GMxD
	 03TAX5UQ7Qw7+lsxnOw2B0D0VaLFojtzIAFXcRlBq0m+ev22ok2n2pooJgOgaQCXT7AT4
	 W2R+YTxQX1PKIW1DmQORyVgyWYdWWF2w2h8k9lNLbWUn8kTZM6c7RRKNyza3NoVNyaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796013428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=8KPTz6cU/bTV5USqptS7SLlYFLaYMJXvejL0uwJ+ELQ=;
	b=QRWcFzgcDL+UPTxIGOzzV0Za7ZWW4QaR27EQnodNZc3haMOft5QN29bMbYZFAX2h2PdQ
	 bNG0PuCE/IiyI9vYqQtmuWxBEv5HC/N7a4VqDzRP93KkdGLk3aTFwpGidVp10eyjgzzj3
	 4Gfnc68MHkvEuxRv0kpFsTfHi5NlkzmdjtwcLy6GXv+ccvceLle0oBXeYY6wZYOC7oXPg
	 Qps8sJGzjhs3Yz21C+cSq2H3wGRpcthUi+MxvHmZqanNJYlVNVZShCUv+E8GwDzpMNYW8
	 gmx818EnYXYw3x4mnxXdydzdT2O858+MpQvWUyczpuTcRGG6P5rh3K4g+8ptRjV8E2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=syiiiHE+;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23EDB606A31C
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 04:37:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23EDB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=syiiiHE+
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-9495e8ae239so1118134185a.2
        for <linux-bluetooth@vger.kernel.org>; Sun, 29 Nov 2026 20:37:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796013427; x=1796618227; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8KPTz6cU/bTV5USqptS7SLlYFLaYMJXvejL0uwJ+ELQ=;
        b=syiiiHE+ygSiMbf19zvTaEvUgxMf+xpfY3bAA/TKvyEsywqSxDMF1wojpcw6Vp4YO0
         j6gjTS12ZHm74lV6WcSOWOTe8BwGmJ0+4d1I6SDpe8B4JLLoP7BwSnopyrAY3Ql1bCir
         tazViRL19cLbeDbba8FULm5ZvEvjMAf8sR7F4+ZTtS4WIqBSdJm/xxgWHwOfcqAVdc/X
         Z1aSIWcOReuW+RSLcq+KdzOP+cxOdf1cHQuU52v9bVygF4ipkj9UUCUKBW9PV6ldL4G+
         PtW+62sXamyx+MzUbAkV7FWhOFcsgzAlIrJKvh3Z+CcR0f5ZFk2H0nUXHMrZPg5u8wON
         fsqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796013427; x=1796618227;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8KPTz6cU/bTV5USqptS7SLlYFLaYMJXvejL0uwJ+ELQ=;
        b=vHY/BNrH45etC4BKG0ToP+Yh6xBnM5aKABkGpErd6DKgq4frhB/O8fH5oiDoiNq92V
         hLHXoDwCHLCcUJt21BNHBaHBmDbdTTHhrHaXt2n4sfwW3Z9Dr7V7rX5/Mowd82P0UgBj
         ebnFfE7/KCxx5CrFiu93v1wJpzhr6ruNGol/xUYUL9Q7Y5cUJFDfI7r9KiggYnhzXPAx
         n1UWkQcsWRiiynBeUuc5Qlj8K1PgZIObDxTMEfZLLQsapgV1wBF/rpv4VDgz5/wRU0LU
         hghJyibkZB59GU/AzFEZgi2bQprsP9DC9yRhCwtT5HWbikflal/KkInWBed7ZmN2Vdxl
         ybhg==
X-Gm-Message-State: APuU4Z+4Zf/vsz9CvybUY8hQKbVNJiKdAmJTMGUhy8FZBxCWE9O5rNXq
	ykvaG3NMA3ojDTFKbp/rmmZVJ6WkzqTr3yx3OO+Z/Bs88rXh6tht/N8Q2WI0LQ==
X-Gm-Gg: AZFdTZcTKKp1lhQi4S2QEkyQ1dd/gU15bww+LmIpqBMS7aasl2uiEOIUNmcaYpqlZ57
	K+aqSJIa1rKlu3fTm7k2VUzBA8FhdtdKfPltVBFf0eoOC+1ClSbG9Ejaz64FWz9S4cMylbzxA85
	HBSUv6zrV3AXpU5R1acTx1ININNX/3TRZ86i1hYoMXX4kl4DLJ5augYxoUWb68H2cdY4Jc5xbjk
	ZeJUZxAZN8sE23alwcj4HZi/nizHE6k1tP2OeRChYEiTVd0b/N77wtfim7+gGQssBfNNKT7sYqq
	9oisfyp99kpqwVG9MW5Ff2/jinpPbEo6UWkWeMBiSKl0q9UzHTBjL3nXgFX5xVeOk4XwugzUnHS
	oHdWVbFwt7veUbY3Kwh+/yYCXYmMZe5Y3Zmy0dumvqdb4Tk3i2Ibda6E9cCz7JyWOH6adYMprtN
	ThQIg6GXK1b7gnOOD38RCXlN1+HTd6Pn9XJUIvGTdBE4hhXKYRGbYrr8UJ6hIFUORMHIlpCmebp
	I9IOaoHaq57F+/hMbPlcEyfqqMR9BCGJhMha8FwbM0RaOr4iEr53qQdypm0rA==
X-Received: by 2002:a05:620a:1301:b0:949:70c1:12fa with SMTP id af79cd13be357-949bab48b78mr5762903385a.72.1796013427028;
        Sun, 29 Nov 2026 20:37:07 -0800 (PST)
Received: from [172.17.0.2] ([48.214.54.58])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb34ac1esm2449893085a.15.2026.11.29.20.37.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:37:06 -0800 (PST)
Message-ID: <6b0cfd72.cebd45ff.2474b0.a953@mx.google.com>
Date: Sun, 29 Nov 2026 20:37:06 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7772409399883768661=="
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
To: linux-bluetooth@vger.kernel.org, junzheyu1@gmail.com
Subject: RE: [6.12.y,v2] Bluetooth: hci_core: lookup hci_conn on RX path on protocol side
In-Reply-To: <20261130041916.132-1-junzheyu1@gmail.com>
References: <20261130041916.132-1-junzheyu1@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7772409399883768661==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: patch failed: include/net/bluetooth/hci_core.h:843
error: include/net/bluetooth/hci_core.h: patch does not apply
error: patch failed: net/bluetooth/hci_core.c:3865
error: net/bluetooth/hci_core.c: patch does not apply
error: patch failed: net/bluetooth/iso.c:2424
error: net/bluetooth/iso.c: patch does not apply
error: patch failed: net/bluetooth/l2cap_core.c:7895
error: net/bluetooth/l2cap_core.c: patch does not apply
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============7772409399883768661==--
