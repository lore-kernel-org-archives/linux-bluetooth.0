Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108397;
	b=D5IpVM8xLaJwWS4j4RUiwwkksXuT15iaM0uxeUt4T8RiN05OtbpzXXtYdoXLqTQ8iOjG
	 jbbRY0V2uZ9gzp9waYvvU3ILB4bwOA15wMPo7IvzSW01dVEzOhyk2T2HLjzKDYaEkR6va
	 IkqL2/ctV5RDbMIUOnkPcL0o8ITp1D/RDhlk/bX8N8KEN9tgZDifHPTnpgSQhjQY73kR4
	 GJ0VSHJd4OLGZQg62M1UOoACCAwOLpeyU2GF+oBmU0xdFynu7cCGKDt2QTURcHWKEWb0x
	 4AXvHYI7+cES7Bp8S9ZwPVxiF/uxWkLKvhJtniXnOJLrL+ceDB8/bRPHdKQR9kMNPgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=Zi74akTsbEv0aeXDugPzN9GUP8uVrYyX4I90LIcgFss=;
	b=UWO2TIvpG9UDxOwKT68IPSKSOnh3nr1oRyBawD3Oli0rgykYwuMTVrngDTBlogVXrRRB
	 Ssl9ZIwj941vIAzC6kzVaf79B8dsuJwGxjU04T6VW0BE4OJT2UK26trBFffTeVCQiBPuT
	 fxFlo2Pr/cxhLoAuq2VG2pT4Z0D6zTeu091mJCToy3LPXFC3O9Kz7rz14EMvyoj/dJ2NR
	 K1R9DwFnv1+ouN0BT9D/+cWhYBRCy3Gvjo1kUoNuZSyHhzbI0MyDgQnKuYSb2dlIQWwC9
	 iTHGd8C4pDTX/ObxWpSjKavPx/FO9CG4B4H+GrVtgKLIeNI5VZpw2KyaTp7T82Jq2Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GjZ65vE2;
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76EFD606A682
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 06:59:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76EFD606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GjZ65vE2
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-4af81963f35so8096990b6e.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 22:59:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796108394; x=1796713194; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Zi74akTsbEv0aeXDugPzN9GUP8uVrYyX4I90LIcgFss=;
        b=GjZ65vE24f3Iw1zhNGT8QAfpbL9S/ayNLZxjvNYH0k47yqVMYTSKMwyYnokwlWb07Z
         eMl9QRo8JPxugKlQ+aIdVgjf8W38iFXPTXqqW7yLvNRVgfT/ecMpHVfBYDDXnEmZGLht
         nA6BUZb+aUmzh+j7u2GEOle93lx0di1IDWvB4y89BcFA5VaKPIvQHzap56vNjBK4V3Rn
         bmS3lmzlWWCwwYWWD/vy8GHYxvG4f4oE8lnrsvqchM9ZK5Od8w3zLOYhWGPoK10M/Bm2
         oT7Fnxq7ozOD4kDlB21Z+OJBpyuMEM2AYJCXu9kTLfnJzSYuY5PSlxJBHFHHYLSPHUep
         wN7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108394; x=1796713194;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Zi74akTsbEv0aeXDugPzN9GUP8uVrYyX4I90LIcgFss=;
        b=YqryVefCkYri5tN9x3y2W6RXGKN25LqhmYxo4BrjW+9i836MuqEf2fquRHcB859eOL
         CyznQwr4Ox+ZwwF74KMW4aIU5NaloHD8MpIps3Np/Ewa+7MVHM6ePSG0RUgg8B9AS2ay
         btbrZ2gKI4UTd0uPtfIUTUrTnCvqMc86GwyAtFTlZK6w3La8jo0QWDl3zO8xTNRX+mTu
         aWSkKZMDDmEKZRqMdd/LUbS+Fo3Dt0xfQCXivRkXw3GSSaU7arFweZLVUlECfr4rWq/j
         f8EO76Y3xe9EPHuPRHQjcn7zap/Chfh4hcmNqaSARU1DmW23iexqLgtk1dfLiBznGjmv
         43gQ==
X-Gm-Message-State: APuU4Z/FVoxBgmH9ODYz/Bz4QUpuKG+Zs3+QyN/vDCk/TCUXj0APrY4H
	k3lzBILIKtMpDm9+tisgSLUJrndqLO3m+FNkE532NL1g5I4ClSnB2gj+WTPNoA==
X-Gm-Gg: AZFdTZdMtx/i2+Ox2pYO2ht+ViVZoyieJ4U74Y4cTfMjjves6s2OWXMONZ3efcv4XXD
	bciad4tTu0s2K70Z3H1xZNaK2aMtoLdl5kIL/0cVBSAnTJig7C96IqclQ4GYpj1X3GZbo/G/Uuo
	9QOJ/tFbPBIY18vDpSu/Bg9P+tGJTNfR4T5Vkt+H1Dm7Rvhoc7/XTGRQZqqAUe25Mqt/UDtYfge
	UP8ICY/K/qtprnfDCBvQHpVDUKE6fuo1Lkva8o7i29F83MJAh5uhBsY7dLxIgnbS1FmR5YyiFe/
	hymR5QWq0LtbVT5mInF91wHM/v+af8GyO4NNNy6xJ1sJB2g1GvPWdY1v9RoxGXvCrjesVa24iEt
	xKpf7TMr/sIP2k43MTZcL6Rh3ia/IdI3KPrxTrZxa0fxHgd1k7+9c1LxtX3OIxwV3u56Gln2Aab
	RzSyRVlfWDNZNd98PXL2O5r5F0wSQ6SlJwFEPk3VREL53+r7P439sq4cdTue+RKW5YUS+/Y5e+q
	duyP+o2Jn2T/wzkOhHfb270yffs2FiJ9bTzIy7KLPuVmZFYaQjnRwHsQ4S0kpG4J/WlZzD02XMn
	czKEf4Ky
X-Received: by 2002:a05:6808:c123:b0:4f5:e12:b47c with SMTP id 5614622812f47-57a0be9dc7amr31850828b6e.48.1796108394403;
        Mon, 30 Nov 2026 22:59:54 -0800 (PST)
Received: from [172.17.0.2] ([52.176.38.192])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a34252987sm25972113b6e.4.2026.11.30.22.59.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:59:53 -0800 (PST)
Message-ID: <6b0e7069.d4759c36.1d1170.5c47@mx.google.com>
Date: Mon, 30 Nov 2026 22:59:53 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8715935409084178070=="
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
To: linux-bluetooth@vger.kernel.org, loreferro01@gmail.com
Subject: RE: [v2] Bluetooth: RFCOMM: Serialize tty unparenting with hci_conn_del_sysfs()
In-Reply-To: <20261130173508.78016-1-loreferro01@gmail.com>
References: <20261130173508.78016-1-loreferro01@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8715935409084178070==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1227174/

---Test result---

Test Summary:
CheckPatch                    PASS      0.73 seconds
VerifyFixes                   PASS      0.09 seconds
VerifySignedoff               PASS      0.10 seconds
GitLint                       PASS      0.28 seconds
SubjectPrefix                 PASS      0.09 seconds
BuildKernel                   PASS      30.84 seconds
CheckAllWarning               PASS      34.91 seconds
CheckSparse                   PASS      37.50 seconds
BuildKernel32                 PASS      30.53 seconds
CheckKernelLLVM               PASS      35.20 seconds
TestRunnerSetup               PASS      757.90 seconds
TestRunner_rfcomm-tester      PASS      5.52 seconds
IncrementalBuild              PASS      28.97 seconds



https://github.com/bluez/bluetooth-next/pull/1261

---
Regards,
Linux Bluetooth


--===============8715935409084178070==--
