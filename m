Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740424;
	b=b06IbQuxnvKE3/VzxqFA5p7p4x19VlzeJfNtfJURiwre4+ZqILAIfjCBHMQ7URsJk+aH
	 EpdsipGJLH0F5rzzL+jYucWXJqgtXtx9LjJhm0wtx/OCazhnRzqxxiJnSF4rG51HqwZC/
	 pPRU4XcJwYFzwgH4YzjDfnRg/msEOwj46MEC1cUNSBncCqpmszQdAdbqyC8+r/7a0D+2c
	 edkjdhrx3Fw+IqHmWNSa0YcvWW22LIt1RvX3TKRop4VDzvb2oTh4bqhm3VjFm8sgyPqiB
	 L0YM8bjlqIE4JHkIItcRAmEsLLX+bWIBTshbtiQnF6sUu6uP6SO+RR1f8foKHXSh0bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740424;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bGZu//kHSycvvk7m4KKDZvy+Fah0YeADQHS4zGJMhDw=;
	b=A5ObYhpiv+ueCjux6vdlPawzvWQDC8ttOaRaJ69uuFMPkRpyPdATZwiGeSxvBZ1jKxQs
	 8/63sY1RCmx/EtnTx32e5m6kPiH81qRg2eEsNynqYKd4DdMdELI+HusqTelLPQGSV+ca1
	 yqdJU3DOqxrLUFOVrJPQkX+clbJkKGxx4Xu37stC+SWyw62+qtLZInlG0Lr3BDVXljwMK
	 5riM0ltrBq+lRs0at0vF7A8IxbKllH9GB/w2iv3XEP/qws3nSm8V2ldEWZXVyHxUIjw21
	 TVwh2GI+ZOXjDUWqXf6OoeF0jCUzqrLf+d/sijU4BIFmSrMD1vrkAma9by+JS86C9NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mDkYcEQw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A9844606A333;
	Tue,  8 Dec 2026 14:33:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mDkYcEQw
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C49551F0092B;
	Tue,  8 Dec 2026 14:33:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740424;
	bh=bGZu//kHSycvvk7m4KKDZvy+Fah0YeADQHS4zGJMhDw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mDkYcEQw2HcaHdT+C/Wz8FtK79U/whNsnbjhufZgpo5dlXEsxV7Mjl/kXtAB5QXnN
	 vM372YFVoPobQzCGjP2dqhEGEDZg0JSgZFVCQHJgUecKp846UGu120l2/5CtBfu5Sb
	 /g2iN+DuslHGparH6hmEADI+/a9lpHr3EmUeY3uApyqUEYUYeL3rpAzBDpgagKAEja
	 Rsb+avbHKBU2RISjwrnbXfHdQN6F2MgU/UbnyDXoHMtguMo9CFbiTKt1PqaDxZVha8
	 3EQNd6T3tAJzse7dZ9FTIu3bK/N5U+inYXSp2qGSsZHOMwoPVgc0D7Dy9Le7qQIcfZ
	 rl95Eff7qbBTA==
Date: Tue, 8 Dec 2026 15:33:40 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>, 
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Ohad Ben-Cohen <ohad@bencohen.org>, 
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>, Venkata Lakshmi Narayana Gubba <gubbaven@codeaurora.org>, 
	linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH v2 8/8] Bluetooth: hci_qca: Cancel memdump work items in
 qca_close()
Message-ID: <qtcmfwhh3yezli72my3ngkrnzimb7myxnchrm5flyjscdcmbuz@zc3ma5e6dr7c>
References: <20261208115641.3436920-1-lee@kernel.org>
 <20261208115641.3436920-9-lee@kernel.org>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208115641.3436920-9-lee@kernel.org>

On Tue, Dec 08, 2026 at 11:55:59AM +0000, Lee Jones wrote:
> qca->ctrl_memdump_timeout is a delayed_work queued on qca->workqueue
> whose pending timer (MEMDUMP_TIMEOUT) is not cancelled by
> destroy_workqueue(qca->workqueue).  If the timer fires after qca_close()
> destroys the workqueue and frees qca, it attempts to queue work onto a
> freed workqueue and triggers a use-after-free.
> 
> Cancel ctrl_memdump_evt first (so qca_controller_memdump() cannot re-arm
> the timeout) and then cancel_delayed_work_sync(&qca->ctrl_memdump_timeout)
> before destroying qca->workqueue and freeing qca.
> 
> Fixes: 7c2c3e63e1e9 ("Bluetooth: hci_qca: Bug fixes while collecting controller memory dump")
> Closes: https://sashiko.dev/#/bug/linux-b888e444-3309-4faa-8310-4c2228c7ee3b
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
